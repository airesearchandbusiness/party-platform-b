#!/usr/bin/env bash
# Open Party's public ports without touching any other service's rules.
#
#   party-firewall.sh            add or reposition Party's rules (default)
#   party-firewall.sh --check    exit 1 if a rule is missing or can never match
#   party-firewall.sh --remove   delete only the rules this script manages
#
# Rules carry the comment "party-platform". Nothing is flushed or rewritten.
set -euo pipefail

readonly COMMENT=party-platform
# -w: wait for the xtables lock. Docker rewrites its chains while the host boots.
readonly IPT=(iptables -w 10)
# Keep these specs byte-stable: `iptables -C` must recognise rules already installed.
# shellcheck disable=SC2054  # the comma belongs to the multiport list
readonly TCP_RULE=(-p tcp -m multiport --dports 8443,7881 -m comment --comment "$COMMENT" -j ACCEPT)
readonly UDP_RULE=(-p udp --dport 7882 -m comment --comment "$COMMENT" -j ACCEPT)

# Positions come from `iptables -S`, whose syntax is stable. Current iptables
# (seen on 1.8.10) prints protocol numbers in `iptables -L -n`: "17", not "udp".
# That silently defeated an earlier name-based match and left the media port
# behind the drop rule.
input_rules() {
  "${IPT[@]}" -S INPUT | awk '$1 == "-A"'
}

# Number of Party's own rule for protocol $1, or nothing when absent.
party_rule_number() {
  input_rules | awk -v proto="$1" -v comment="$COMMENT" '
    { n++ }
    index($0, " -p " proto " ") && index($0, "--comment " comment " ") { print n; exit }'
}

# Number of the first rule that drops or rejects every packet of protocol $1
# (optionally limited to an interface). Rules aimed at particular sources,
# ports or connection states are skipped on purpose: Party's ACCEPT must not
# jump ahead of somebody else's blocklist.
first_catch_all() {
  input_rules | awk -v proto="$1" '
    { n++; rule = $0 }
    {
      sub(/^-A INPUT/, "", rule)
      gsub(/ -m comment --comment ("[^"]*"|[^ ]+)/, "", rule)
      negated = (rule ~ / ! -p [^ ]+/)
      rule_proto = ""
      if (match(rule, / -p [^ ]+/)) rule_proto = substr(rule, RSTART + 4, RLENGTH - 4)
      sub(/( !)? -p [^ ]+/, "", rule)
      sub(/( !)? -i [^ ]+/, "", rule)
      if (rule !~ /^ -j (DROP|REJECT( --reject-with [^ ]+)?)$/) next
      if (rule_proto == "" || rule_proto == "all" || (rule_proto == proto) != negated) { print n; exit }
    }'
}

rule_exists() {
  "${IPT[@]}" -C INPUT "$@" 2>/dev/null
}

# A rule that sits behind a catch-all drop exists but never matches.
rule_is_effective() {
  local proto=$1 own blocker
  shift
  rule_exists "$@" || return 1
  own=$(party_rule_number "$proto")
  blocker=$(first_catch_all "$proto")
  [[ -z $blocker || -z $own || $own -lt $blocker ]]
}

ensure_rule() {
  local proto=$1 blocker
  shift
  if rule_is_effective "$proto" "$@"; then
    return 0
  fi
  if rule_exists "$@"; then
    "${IPT[@]}" -D INPUT "$@"
  fi
  blocker=$(first_catch_all "$proto")
  if [[ -n $blocker ]]; then
    "${IPT[@]}" -I INPUT "$blocker" "$@"
  else
    "${IPT[@]}" -A INPUT "$@"
  fi
}

remove_rule() {
  while rule_exists "$@"; do
    "${IPT[@]}" -D INPUT "$@"
  done
}

check_rule() {
  local label=$1
  shift
  if rule_is_effective "$@"; then
    echo "ok: $label"
  else
    echo "missing or shadowed by an earlier drop rule: $label" >&2
    return 1
  fi
}

case "${1:-}" in
  "")
    ensure_rule tcp "${TCP_RULE[@]}"
    ensure_rule udp "${UDP_RULE[@]}"
    ;;
  --check)
    status=0
    check_rule "tcp 8443,7881" tcp "${TCP_RULE[@]}" || status=1
    check_rule "udp 7882" udp "${UDP_RULE[@]}" || status=1
    exit "$status"
    ;;
  --remove)
    remove_rule "${TCP_RULE[@]}"
    remove_rule "${UDP_RULE[@]}"
    ;;
  *)
    echo "usage: ${0##*/} [--check|--remove]" >&2
    exit 64
    ;;
esac
