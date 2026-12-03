#!/usr/bin/env bash
# Open Party's public ports without touching any other service's rules.
#
#   party-firewall.sh            add or reposition Party's rules (default)
#   party-firewall.sh --check    report whether the rules are in place
#   party-firewall.sh --remove   delete only the rules this script manages
#
# Exit status:
#   0   the rules are in place and no rule ahead of them is beyond the script
#   1   (--check) a rule is missing, comes after a rule that drops its traffic,
#       or comes before a blocklist rule, or a rule it cannot judge, that it
#       must not bypass; a plain run moves it behind that rule
#   2   a rule ahead of Party's may drop its traffic and the script cannot tell
#       (a jump to another chain, a drop limited to an interface or aimed at
#       ports, states or matches it does not understand); a plain run has
#       still installed the rules
#   64  usage
#   any other status comes from iptables itself, whose message is printed
#
# Rules carry the comment "party-platform". Nothing is flushed or rewritten.
set -euo pipefail

readonly COMMENT=party-platform
# -w without a limit: wait for the xtables lock as long as it takes, as plain
# iptables does. Docker and netfilter-persistent rewrite the rules while the
# host boots; with a time limit iptables-legacy gives up (status 4) instead.
readonly IPT=(iptables -w)
# Keep these specs byte-stable: `iptables -C` must recognise rules already installed.
# shellcheck disable=SC2054  # the comma belongs to the multiport list
readonly TCP_RULE=(-p tcp -m multiport --dports 8443,7881 -m comment --comment "$COMMENT" -j ACCEPT)
readonly UDP_RULE=(-p udp --dport 7882 -m comment --comment "$COMMENT" -j ACCEPT)
# The same rules as `iptables -S` prints them, to find their positions.
readonly TCP_LISTED="-A INPUT ${TCP_RULE[*]}"
readonly UDP_LISTED="-A INPUT -p udp -m udp --dport 7882 -m comment --comment $COMMENT -j ACCEPT"

fail() {
  local status=$1
  shift
  echo "party-firewall: $*" >&2
  exit "$status"
}

# Every decision reads one listing. A listing that fails stops the script; it
# never reads as an empty chain.
take_snapshot() {
  RULES=$("${IPT[@]}" -S INPUT) || fail "$?" "cannot list the INPUT chain (iptables -S failed)"
}

# Status 1 from `iptables -C` means the rule is absent; anything else is an error.
rule_exists() {
  local err status=0
  err=$("${IPT[@]}" -C INPUT "$@" 2>&1) || status=$?
  case $status in
    0) return 0 ;;
    1) return 1 ;;
    *) fail "$status" "iptables -C failed: $err" ;;
  esac
}

# Reads the snapshot for one protocol (-v proto=tcp|udp) and prints
#   <own> <insert> <why> <at>
# own: position of Party's rule, 0 when not listed; insert: where it belongs, 0
# to append; why: "ok", "behind" (rule <at> drops its traffic first) or
# "bypasses" (it comes before rule <at>, a blocklist or a rule the script cannot
# judge, ahead of the drop). Then one line per rule ahead of Party's that may
# drop its traffic and that the script cannot judge.
#
# Each INPUT rule is sorted by what it can do to Party's traffic:
#   pass     cannot drop it: ACCEPT, other protocols, other ports, ...
#   log      LOG or NFLOG; Party's rule goes in front of these when they sit
#            right before the drop, so accepted traffic is not logged as denied
#   narrow   drops it, or hands it to another chain, only from some sources
#            (-s, an ipset src match) or in state INVALID; stays ahead
#   all      drops or rejects all of it; Party's rule goes in front of it
#   iface    the same, limited to an interface (see END)
#   unknown  might drop it; the script stays behind it and reports it
# Under policy DROP, RETURN drops like DROP does.
# shellcheck disable=SC2016  # an awk program, not shell
readonly ANALYZE='
function proto_matches(v) {
  return v == "all" || v == "0" || v == proto || v == pnum
}

# How many of Party ports a --dport/--dports value matches.
function covered(spec,    parts, np, i, j, lo, hi, c, n, hit) {
  np = split(spec, parts, ",")
  n = 0
  for (j = 1; j <= nwant; j++) {
    hit = 0
    for (i = 1; i <= np; i++) {
      lo = parts[i]; hi = parts[i]
      c = index(parts[i], ":")
      if (c) {
        lo = substr(parts[i], 1, c - 1); if (lo == "") lo = 0
        hi = substr(parts[i], c + 1); if (hi == "") hi = 65535
      }
      if (want[j] + 0 >= lo + 0 && want[j] + 0 <= hi + 0) hit = 1
    }
    n += hit
  }
  return n
}

function classify(line,    rule, target, droplike, matches, t, nt, i, tok, neg,
                  has_proto, proto_ok, iface, narrow, excluded, unparsed, c) {
  if (line == own || line == other) return "party"
  rule = line
  sub(/^-A INPUT/, "", rule)
  gsub(/ -m comment --comment ("([^"\\]|\\.)*"|[^ ]+)/, "", rule)
  target = ""
  matches = rule
  if (match(rule, / -[jg] [^ ]+/)) {
    target = substr(rule, RSTART + 4, RLENGTH - 4)
    if (substr(rule, RSTART + 2, 1) == "g") target = "goto " target
    matches = substr(rule, 1, RSTART - 1)
  }
  if (target == "" || target == "ACCEPT" || target == "MARK" || target == "CONNMARK") return "pass"
  if (target == "LOG" || target == "NFLOG") return "log"
  if (target == "RETURN" && policy != "DROP") return "pass"
  droplike = (target == "DROP" || target == "REJECT" || target == "RETURN")

  unparsed = index(matches, "\"") > 0
  nt = split(matches, t, " ")
  neg = 0
  for (i = 1; i <= nt; i++) {
    tok = t[i]
    if (tok == "!") { neg = 1; continue }
    if (tok == "-p") {
      has_proto = 1
      proto_ok = (proto_matches(t[++i]) != neg)
    } else if (tok == "-m") {
      # Loading these modules matches nothing by itself; their options follow.
      if (t[++i] !~ /^(tcp|udp|multiport|conntrack|state|set)$/) unparsed = 1
    } else if (tok == "-i") {
      iface = 1
      i++
    } else if (tok == "-s") {
      if (neg) unparsed = 1; else narrow = 1
      i++
    } else if (tok == "--match-set") {
      # An ipset blocklist (crowdsec, fail2ban): matches some sources only.
      if (!neg && t[i + 2] == "src") narrow = 1; else unparsed = 1
      i += 2
    } else if (tok == "--dport" || tok == "--dports") {
      c = covered(t[++i])
      if (neg) c = nwant - c
      # A drop aimed at Party ports is deliberate: never jump ahead of it.
      if (c == 0) excluded = 1; else unparsed = 1
    } else if (tok == "--ctstate" || tok == "--state") {
      if (!neg && t[i + 1] == "INVALID") narrow = 1; else unparsed = 1
      i++
    } else {
      unparsed = 1
    }
    neg = 0
  }
  if (has_proto && !proto_ok) return "pass"
  if (excluded) return "pass"
  # ACCEPT and friends returned above, so any other target here (DROP, REJECT,
  # a jump to a blocklist chain, ...) may drop traffic from those sources.
  if (narrow) return "narrow"
  if (unparsed || !droplike) return "unknown"
  return iface ? "iface" : "all"
}

BEGIN {
  nwant = split(ports, want, ",")
  pnum = (proto == "tcp") ? 6 : 17
}
$1 == "-P" && $2 == "INPUT" { policy = $3; next }
$1 == "-A" {
  n++
  text[n] = $0
  kind[n] = classify($0)
  if (!own_at && $0 == own) own_at = n
}
END {
  # A drop limited to an interface is where Party goes only when no blocklist
  # or unknown rule follows it before the next drop of everything: Party would
  # jump ahead of those too. Otherwise it counts as unknown.
  for (i = 1; i <= n && !blocker; i++) {
    if (kind[i] == "all") blocker = i
    else if (kind[i] == "iface") {
      safe = 1
      for (j = i + 1; j <= n && kind[j] != "all"; j++)
        if (kind[j] == "narrow" || kind[j] == "unknown") safe = 0
      if (safe) blocker = i; else kind[i] = "unknown"
    }
  }
  if (!blocker && policy == "DROP") blocker = n + 1
  limit = blocker ? blocker : n + 1
  for (j = limit - 1; blocker && j >= 1 && (kind[j] == "log" || kind[j] == "party"); j--)
    if (kind[j] == "log") limit = j
  why = "ok"; at = 0
  if (own_at && own_at >= limit) { why = "behind"; at = blocker }
  for (j = own_at + 1; own_at && why == "ok" && j < limit; j++)
    if (kind[j] == "narrow" || kind[j] == "unknown") { why = "bypasses"; at = j }
  print own_at + 0, (limit > n ? 0 : limit), why, at
  for (j = 1; j < (own_at ? own_at : limit); j++)
    if (kind[j] == "unknown") print "rule " j ": " text[j]
}'

# Sets OWN, INSERT, WHY, AT and UNKNOWN for protocol $1 from the snapshot.
analyze() {
  local proto=$1 ports own other result
  if [[ $proto == tcp ]]; then
    ports=8443,7881 own=$TCP_LISTED other=$UDP_LISTED
  else
    ports=7882 own=$UDP_LISTED other=$TCP_LISTED
  fi
  result=$(awk -v proto="$proto" -v ports="$ports" -v own="$own" -v other="$other" \
    "$ANALYZE" <<<"$RULES") || fail 70 "could not read the INPUT chain listing"
  read -r OWN INSERT WHY AT <<<"${result%%$'\n'*}"
  UNKNOWN=
  if [[ $result == *$'\n'* ]]; then
    UNKNOWN=${result#*$'\n'}
  fi
}

ensure_rule() {
  local proto=$1
  shift
  take_snapshot
  analyze "$proto"
  if rule_exists "$@"; then
    ((OWN > 0)) || fail 2 "iptables -S does not list Party's $proto rule as expected; place it by hand"
    [[ $WHY != ok ]] || return 0
    remove_rule "$@"
    take_snapshot
    analyze "$proto"
  fi
  if ((INSERT > 0)); then
    "${IPT[@]}" -I INPUT "$INSERT" "$@"
  else
    "${IPT[@]}" -A INPUT "$@"
  fi
}

remove_rule() {
  while rule_exists "$@"; do
    "${IPT[@]}" -D INPUT "$@"
  done
}

# Prints "ok: <label>", or explains on stderr and returns 1 or 2 (see the top).
check_rule() {
  local label=$1 proto=$2
  shift 2
  take_snapshot
  analyze "$proto"
  if ! rule_exists "$@"; then
    echo "missing: $label" >&2
    return 1
  fi
  if ((OWN == 0)); then
    echo "cannot verify $label: iptables -S does not list the rule as expected" >&2
    return 2
  fi
  case $WHY in
    behind)
      echo "shadowed: $label comes after rule $AT, which drops its traffic" >&2
      return 1
      ;;
    bypasses)
      echo "misplaced: $label comes before rule $AT, which may drop its traffic, and lets that traffic past it" >&2
      return 1
      ;;
  esac
  if [[ -n $UNKNOWN ]]; then
    echo "cannot verify $label: these earlier INPUT rules may drop its traffic" >&2
    echo "  ${UNKNOWN//$'\n'/$'\n'  }" >&2
    return 2
  fi
  echo "ok: $label"
}

# A known problem (1) outranks a possible one (2).
check_all() {
  local tcp=0 udp=0
  check_rule "tcp 8443,7881" tcp "${TCP_RULE[@]}" || tcp=$?
  check_rule "udp 7882" udp "${UDP_RULE[@]}" || udp=$?
  if ((tcp == 1 || udp == 1)); then
    return 1
  fi
  return $((tcp > udp ? tcp : udp))
}

case "${1:-}" in
  "" | --check | --remove) ;;
  *)
    echo "usage: ${0##*/} [--check|--remove]" >&2
    exit 64
    ;;
esac
command -v iptables >/dev/null || fail 127 "iptables not found"

case "${1:-}" in
  "")
    ensure_rule tcp "${TCP_RULE[@]}"
    ensure_rule udp "${UDP_RULE[@]}"
    status=0
    check_all >/dev/null || status=$?
    if ((status == 2)); then
      echo "party-firewall: Party's rules are installed, but the rules listed above may still drop its traffic" >&2
    fi
    exit "$status"
    ;;
  --check)
    status=0
    check_all || status=$?
    exit "$status"
    ;;
  --remove)
    remove_rule "${TCP_RULE[@]}"
    remove_rule "${UDP_RULE[@]}"
    ;;
esac
