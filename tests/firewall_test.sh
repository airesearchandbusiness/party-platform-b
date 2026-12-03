#!/usr/bin/env bash
# Exercise deploy/party-firewall.sh against real iptables.
#
# Every scenario runs in its own throwaway network namespace, so the machine's
# firewall is never read or changed. Needs root: sudo bash tests/firewall_test.sh
#
# Scenario steps are single-quoted on purpose; they are evaluated in the namespace.
# shellcheck disable=SC2016
set -euo pipefail

SCRIPT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/deploy/party-firewall.sh
export SCRIPT  # read by the evaluated scenario steps
readonly UNIT=${SCRIPT%.sh}.service
readonly TCP='-A INPUT -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT'
readonly UDP='-A INPUT -p udp -m udp --dport 7882 -m comment --comment party-platform -j ACCEPT'

if ((EUID != 0)); then
  echo "run as root: sudo bash ${BASH_SOURCE[0]}" >&2
  exit 1
fi

if [[ ${1:-} == --scenario ]]; then
  # Inside the namespace: build the pre-existing rules, run the steps, print the chain.
  TMPDIR=$(mktemp -d)
  export TMPDIR
  trap 'rm -rf "$TMPDIR"' EXIT
  # `! command` never trips errexit, so outcomes are asserted explicitly.
  # These helpers are called only from the evaluated steps. ShellCheck 0.11 and
  # later report that as SC2329, earlier versions (CI's runner) as SC2317.
  # shellcheck disable=SC2317,SC2329
  {
    # expect_status <status> <command...>: the command must exit with exactly that status.
    expect_status() {
      local want=$1 rc=0
      shift
      "$@" >/dev/null 2>&1 || rc=$?
      if ((rc != want)); then
        echo "expected status $want, got $rc from: $*" >&2
        exit 1
      fi
    }

    # fake_iptables <shell>: print a directory holding an `iptables` that runs
    # <shell> first and then hands over to the real iptables.
    fake_iptables() {
      local dir
      dir=$(mktemp -d)
      printf '#!/bin/bash\n%s\nexec %q "$@"\n' "$1" "$(command -v iptables)" >"$dir/iptables"
      chmod +x "$dir/iptables"
      echo "$dir"
    }
  }
  eval "$2"
  iptables -S INPUT
  exit 0
fi

failures=0

# scenario <name> <shell run inside a fresh namespace> <expected `iptables -S INPUT`>
scenario() {
  local name=$1 steps=$2 expected=$3 actual
  if ! actual=$(unshare -n bash "${BASH_SOURCE[0]}" --scenario "$steps" 2>&1); then
    echo "FAIL  $name (steps exited non-zero)"
    echo "      ${actual//$'\n'/$'\n'      }"
    failures=$((failures + 1))
  elif [[ $actual == "$expected" ]]; then
    echo "ok    $name"
  else
    echo "FAIL  $name"
    diff <(echo "$expected") <(echo "$actual") | sed 's/^/      /' || true
    failures=$((failures + 1))
  fi
}

scenario "empty chain: rules are appended once" \
  'bash "$SCRIPT"; bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
$TCP
$UDP"

scenario "udp drop rule: media port goes in front of it" \
  'iptables -A INPUT -p tcp --dport 22 -j ACCEPT
   iptables -A INPUT -p udp -j DROP
   bash "$SCRIPT"; bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
-A INPUT -p tcp -m tcp --dport 22 -j ACCEPT
$UDP
-A INPUT -p udp -j DROP
$TCP"

scenario "bare -m udp drop rule is a catch-all too" \
  'iptables -A INPUT -p udp -m udp -j DROP
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
$UDP
-A INPUT -p udp -m udp -j DROP
$TCP"

scenario "udp drop then drop of everything: each rule goes in front of the first that drops it" \
  'iptables -A INPUT -p udp -j DROP
   iptables -A INPUT -j DROP
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
$UDP
-A INPUT -p udp -j DROP
$TCP
-A INPUT -j DROP"

scenario "final reject rule: both rules go in front of it" \
  'iptables -A INPUT -i lo -j ACCEPT
   iptables -A INPUT -j REJECT --reject-with icmp-host-prohibited
   bash "$SCRIPT"; bash "$SCRIPT"' \
  "-P INPUT ACCEPT
-A INPUT -i lo -j ACCEPT
$TCP
$UDP
-A INPUT -j REJECT --reject-with icmp-host-prohibited"

scenario "catch-all with a one-word comment" \
  'iptables -A INPUT -m comment --comment blocklist -j DROP
   bash "$SCRIPT"' \
  "-P INPUT ACCEPT
$TCP
$UDP
-A INPUT -m comment --comment blocklist -j DROP"

scenario "catch-all with quotes in its comment" \
  'iptables -A INPUT -m comment --comment '\''say "hi" there'\'' -j DROP
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
$TCP
$UDP
-A INPUT -m comment --comment \"say \\\"hi\\\" there\" -j DROP"

scenario "a drop limited to an interface, with nothing behind it, counts as a catch-all" \
  'iptables -A INPUT -i eth0 -m comment --comment "default deny" -j DROP
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
$TCP
$UDP
-A INPUT -i eth0 -m comment --comment \"default deny\" -j DROP"

scenario "negated interface drop, with nothing behind it, counts as a catch-all" \
  'iptables -A INPUT ! -i lo -j DROP
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
$TCP
$UDP
-A INPUT ! -i lo -j DROP"

scenario "interface drop ahead of a blocklist: Party stays behind the blocklist and says it cannot verify" \
  'iptables -A INPUT -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
   iptables -A INPUT -i wg0 -j DROP
   iptables -A INPUT -s 203.0.113.9/32 -m comment --comment blocklist -j DROP
   iptables -A INPUT -p tcp --dport 22 -j ACCEPT
   iptables -A INPUT -j DROP
   expect_status 2 bash "$SCRIPT"
   expect_status 2 bash "$SCRIPT" --check
   out=$(bash "$SCRIPT" --check 2>&1) || true
   [[ $out == *"rule 2: -A INPUT -i wg0 -j DROP"* ]]' \
  "-P INPUT ACCEPT
-A INPUT -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
-A INPUT -i wg0 -j DROP
-A INPUT -s 203.0.113.9/32 -m comment --comment blocklist -j DROP
-A INPUT -p tcp -m tcp --dport 22 -j ACCEPT
$TCP
$UDP
-A INPUT -j DROP"

scenario "rules an earlier version put ahead of a blocklist are moved behind it" \
  'iptables -A INPUT -i wg0 -j DROP
   iptables -A INPUT -s 203.0.113.9/32 -j DROP
   iptables -A INPUT -j DROP
   iptables -I INPUT 1 -p udp --dport 7882 -m comment --comment party-platform -j ACCEPT
   iptables -I INPUT 1 -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT
   expect_status 1 bash "$SCRIPT" --check
   expect_status 2 bash "$SCRIPT"' \
  "-P INPUT ACCEPT
-A INPUT -i wg0 -j DROP
-A INPUT -s 203.0.113.9/32 -j DROP
$TCP
$UDP
-A INPUT -j DROP"

scenario "interface drop ahead of a blocklist chain: Party stays behind the jump" \
  'iptables -N BL
   iptables -A BL -j DROP
   iptables -A INPUT -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
   iptables -A INPUT -i wg0 -j DROP
   iptables -A INPUT -s 203.0.113.0/24 -j BL
   iptables -A INPUT -p tcp --dport 22 -j ACCEPT
   iptables -A INPUT -j DROP
   expect_status 2 bash "$SCRIPT"
   expect_status 2 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
-A INPUT -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
-A INPUT -i wg0 -j DROP
-A INPUT -s 203.0.113.0/24 -j BL
-A INPUT -p tcp -m tcp --dport 22 -j ACCEPT
$TCP
$UDP
-A INPUT -j DROP"

scenario "rules an earlier version put ahead of a blocklist chain are moved behind it" \
  'iptables -N BL
   iptables -A BL -j DROP
   iptables -A INPUT -s 203.0.113.0/24 -j BL
   iptables -A INPUT -j DROP
   iptables -I INPUT 1 -p udp --dport 7882 -m comment --comment party-platform -j ACCEPT
   iptables -I INPUT 1 -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT
   expect_status 1 bash "$SCRIPT" --check
   expect_status 0 bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
-A INPUT -s 203.0.113.0/24 -j BL
$TCP
$UDP
-A INPUT -j DROP"

scenario "rules an earlier version put ahead of a rule it cannot judge are moved behind it" \
  'iptables -A INPUT -i wg0 -j DROP
   iptables -A INPUT -m recent --rcheck --name bad --rsource -j DROP
   iptables -A INPUT -j DROP
   iptables -I INPUT 1 -p udp --dport 7882 -m comment --comment party-platform -j ACCEPT
   iptables -I INPUT 1 -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT
   expect_status 1 bash "$SCRIPT" --check
   expect_status 2 bash "$SCRIPT"
   expect_status 2 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
-A INPUT -i wg0 -j DROP
-A INPUT -m recent --rcheck --name bad --mask 255.255.255.255 --rsource -j DROP
$TCP
$UDP
-A INPUT -j DROP"

# The ipset tool is not always installed, so `iptables -S` shows the script an
# ipset rule ($SET_RULE) in place of a stand-in rule at the same position.
export STAND_IN="-A INPUT -s 198.51.100.7/32 -m comment --comment ipset-stand-in -j DROP"
# shellcheck disable=SC2016  # runs inside the iptables shim
export IPSET_SHIM='if [[ $1 == -w && $2 == -S ]]; then
  out=$("$REAL_IPTABLES" "$@") || exit
  while IFS= read -r line; do
    if [[ $line == "$STAND_IN" ]]; then echo "$SET_RULE"; else echo "$line"; fi
  done <<<"$out"
  exit 0
fi'
ipset_scenario() {
  local name=$1 want=$3
  export SET_RULE=$2
  # shellcheck disable=SC2016  # expanded inside the namespace
  scenario "$name" \
    'iptables $STAND_IN
     iptables -A INPUT -j DROP
     REAL_IPTABLES=$(command -v iptables) && export REAL_IPTABLES
     fake=$(fake_iptables "$IPSET_SHIM")
     PATH=$fake:$PATH expect_status '"$want"' bash "$SCRIPT"
     PATH=$fake:$PATH expect_status '"$want"' bash "$SCRIPT" --check' \
    "-P INPUT ACCEPT
$STAND_IN
$TCP
$UDP
-A INPUT -j DROP"
}
ipset_scenario "an ipset source blocklist stays ahead of Party's rules" \
  "-A INPUT -m set --match-set crowdsec-blacklists src -j DROP" 0
ipset_scenario "an ipset match on destinations cannot be judged" \
  "-A INPUT -m set --match-set crowdsec-blacklists dst -j DROP" 2

scenario "negated protocol drop only affects the other protocol" \
  'iptables -A INPUT ! -p tcp -j DROP
   bash "$SCRIPT"' \
  "-P INPUT ACCEPT
$UDP
-A INPUT ! -p tcp -j DROP
$TCP"

scenario "targeted blocks stay ahead of Party's rules" \
  'iptables -A INPUT -s 203.0.113.9/32 -j DROP
   iptables -A INPUT -m conntrack --ctstate INVALID -j DROP
   iptables -A INPUT -p udp -m udp --dport 53 -j DROP
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
-A INPUT -s 203.0.113.9/32 -j DROP
-A INPUT -m conntrack --ctstate INVALID -j DROP
-A INPUT -p udp -m udp --dport 53 -j DROP
$TCP
$UDP"

# A rule the script cannot judge may drop Party's traffic: a plain run still
# installs the rules behind it, and both the run and --check exit 2.
cannot_judge() {
  local rule=$1
  scenario "cannot judge: $rule" \
    "printf '*filter\n:MYFW - [0:0]\n-A MYFW -j DROP\n%s\nCOMMIT\n' $(printf %q "$rule") | iptables-restore --noflush
     expect_status 2 bash \"\$SCRIPT\"
     expect_status 2 bash \"\$SCRIPT\" --check" \
    "-P INPUT ACCEPT
$rule
$TCP
$UDP"
}
cannot_judge "-A INPUT -j MYFW"
cannot_judge "-A INPUT -p udp -g MYFW"
cannot_judge "-A INPUT -p udp -m udp --dport 1024:65535 -j DROP"
cannot_judge "-A INPUT -p udp -m udp ! --dport 51820 -j DROP"
cannot_judge "-A INPUT -p udp -m udp --dport 7882 -j DROP"
cannot_judge "-A INPUT -p tcp -m multiport --dports 7881,9000 -j DROP"
cannot_judge "-A INPUT -m conntrack --ctstate NEW -j DROP"
cannot_judge "-A INPUT ! -s 10.0.0.0/8 -j DROP"
cannot_judge "-A INPUT -d 192.0.2.1/32 -j DROP"
cannot_judge "-A INPUT -m limit --limit 5/min -j REJECT --reject-with icmp-port-unreachable"

scenario "RETURN under policy DROP is a catch-all" \
  'iptables -P INPUT DROP
   iptables -A INPUT -i lo -j ACCEPT
   iptables -A INPUT -j RETURN
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT DROP
-A INPUT -i lo -j ACCEPT
$TCP
$UDP
-A INPUT -j RETURN"

scenario "LOG rule right before the drop: Party goes in front of both" \
  'iptables -A INPUT -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
   iptables -A INPUT -m limit --limit 5/min -j LOG --log-prefix "iptables denied: " --log-level 7
   iptables -A INPUT -j DROP
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
-A INPUT -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
$TCP
$UDP
-A INPUT -m limit --limit 5/min -j LOG --log-prefix \"iptables denied: \" --log-level 7
-A INPUT -j DROP"

scenario "rules between a LOG rule and the drop are moved in front of the LOG rule" \
  'iptables -A INPUT -j LOG --log-prefix denied
   iptables -A INPUT -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT
   iptables -A INPUT -p udp --dport 7882 -m comment --comment party-platform -j ACCEPT
   iptables -A INPUT -j DROP
   expect_status 1 bash "$SCRIPT" --check
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
$TCP
$UDP
-A INPUT -j LOG --log-prefix denied
-A INPUT -j DROP"

scenario "policy DROP with a final LOG rule: Party goes in front of it" \
  'iptables -P INPUT DROP
   iptables -A INPUT -j LOG --log-prefix denied
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT DROP
$TCP
$UDP
-A INPUT -j LOG --log-prefix denied"

scenario "rule left behind the drop by an earlier version is repositioned" \
  'iptables -A INPUT -p udp -j DROP
   iptables -A INPUT -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT
   iptables -A INPUT -p udp --dport 7882 -m comment --comment party-platform -j ACCEPT
   expect_status 1 bash "$SCRIPT" --check
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
$UDP
-A INPUT -p udp -j DROP
$TCP"

scenario "tcp rule behind a tcp reject is repositioned" \
  'iptables -A INPUT -p tcp -m tcp -j REJECT --reject-with tcp-reset
   iptables -A INPUT -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT
   expect_status 1 bash "$SCRIPT" --check
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
$TCP
-A INPUT -p tcp -m tcp -j REJECT --reject-with tcp-reset
$UDP"

scenario "other rules tagged party-platform do not stand in for Party's own" \
  'iptables -A INPUT -s 10.0.0.0/8 -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT
   iptables -A INPUT -p udp --dport 3478 -m comment --comment party-platform -j ACCEPT
   iptables -A INPUT -j DROP
   iptables -A INPUT -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT
   iptables -A INPUT -p udp --dport 7882 -m comment --comment party-platform -j ACCEPT
   expect_status 1 bash "$SCRIPT" --check
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
-A INPUT -s 10.0.0.0/8 -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT
-A INPUT -p udp -m udp --dport 3478 -m comment --comment party-platform -j ACCEPT
$TCP
$UDP
-A INPUT -j DROP"

scenario "very long chain after an early drop: the run completes" \
  '{ echo "*filter"
     echo "-A INPUT -i lo -j ACCEPT"
     echo "-A INPUT -p udp -j DROP"
     for port in $(seq 10001 14000); do
       echo "-A INPUT -p tcp -m tcp --dport $port -m comment --comment filler -j ACCEPT"
     done
     echo "-A INPUT -j DROP"
     echo COMMIT; } | iptables-restore
   expect_status 0 bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check
   iptables-save | grep -v -- "--comment filler" | iptables-restore' \
  "-P INPUT ACCEPT
-A INPUT -i lo -j ACCEPT
$UDP
-A INPUT -p udp -j DROP
$TCP
-A INPUT -j DROP"

scenario "--check fails when a rule is missing and changes nothing" \
  'iptables -A INPUT -p tcp --dport 22 -j ACCEPT
   expect_status 1 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
-A INPUT -p tcp -m tcp --dport 22 -j ACCEPT"

scenario "a failed listing stops the run and --check instead of reading as an empty chain" \
  'iptables -A INPUT -p udp -j DROP
   iptables -A INPUT -p udp --dport 7882 -m comment --comment party-platform -j ACCEPT
   fake=$(fake_iptables '\''[[ " $* " != *" -S "* ]] || exit 4'\'')
   PATH=$fake:$PATH expect_status 4 bash "$SCRIPT"
   PATH=$fake:$PATH expect_status 4 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
-A INPUT -p udp -j DROP
$UDP"

scenario "a failed rule check stops the script instead of adding duplicates" \
  'bash "$SCRIPT"
   fake=$(fake_iptables '\''[[ " $* " != *" -C "* ]] || exit 4'\'')
   PATH=$fake:$PATH expect_status 4 bash "$SCRIPT"
   PATH=$fake:$PATH expect_status 4 bash "$SCRIPT"
   PATH=$fake:$PATH expect_status 4 bash "$SCRIPT" --check
   PATH=$fake:$PATH expect_status 4 bash "$SCRIPT" --remove' \
  "-P INPUT ACCEPT
$TCP
$UDP"

scenario "without iptables every mode fails" \
  'bash "$SCRIPT"
   bash=$(command -v bash)
   PATH=/nonexistent expect_status 127 "$bash" "$SCRIPT"
   PATH=/nonexistent expect_status 127 "$bash" "$SCRIPT" --check
   PATH=/nonexistent expect_status 127 "$bash" "$SCRIPT" --remove' \
  "-P INPUT ACCEPT
$TCP
$UDP"

# Each wait outlasts the 10 seconds an earlier version allowed per iptables call.
scenario "iptables-legacy: the run and --check wait out a held xtables lock" \
  'legacy=$(mktemp -d)
   printf "#!/bin/sh\nexec iptables-legacy \"\$@\"\n" >"$legacy/iptables"
   chmod +x "$legacy/iptables"
   PATH=$legacy:$PATH
   XTABLES_LOCKFILE=$(mktemp)
   export XTABLES_LOCKFILE
   hold_lock() { flock "$XTABLES_LOCKFILE" sleep 12 >/dev/null 2>&1 & sleep 1; }
   hold_lock
   expect_status 0 bash "$SCRIPT"
   wait
   hold_lock
   expect_status 0 bash "$SCRIPT" --check
   wait' \
  "-P INPUT ACCEPT
$TCP
$UDP"

scenario "rules restored from a saved ruleset are put back by the next run" \
  'iptables -A INPUT -i lo -j ACCEPT
   iptables -A INPUT -j DROP
   saved=$(iptables-save)
   bash "$SCRIPT"
   iptables-restore <<<"$saved"
   expect_status 1 bash "$SCRIPT" --check
   bash "$SCRIPT"
   expect_status 0 bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
-A INPUT -i lo -j ACCEPT
$TCP
$UDP
-A INPUT -j DROP"

scenario "--remove deletes only Party's rules" \
  'iptables -A INPUT -p tcp --dport 22 -j ACCEPT
   iptables -A INPUT -p udp -j DROP
   bash "$SCRIPT"
   bash "$SCRIPT" --remove; bash "$SCRIPT" --remove' \
  "-P INPUT ACCEPT
-A INPUT -p tcp -m tcp --dport 22 -j ACCEPT
-A INPUT -p udp -j DROP"

scenario "--remove deletes every copy of Party's rules" \
  'for copy in 1 2; do
     iptables -A INPUT -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT
     iptables -A INPUT -p udp --dport 7882 -m comment --comment party-platform -j ACCEPT
   done
   iptables -A INPUT -p tcp --dport 22 -j ACCEPT
   bash "$SCRIPT" --remove' \
  "-P INPUT ACCEPT
-A INPUT -p tcp -m tcp --dport 22 -j ACCEPT"

scenario "unknown option is rejected without touching the chain" \
  'expect_status 64 bash "$SCRIPT" --flush' \
  "-P INPUT ACCEPT"

# netfilter-persistent restores a saved ruleset without Party's rules whenever it
# starts or restarts; the unit must follow it and run again.
if grep -qx 'After=.*netfilter-persistent\.service.*' "$UNIT" &&
  grep -qx 'PartOf=netfilter-persistent\.service' "$UNIT" &&
  grep -qx 'WantedBy=.*netfilter-persistent\.service.*' "$UNIT"; then
  echo "ok    the unit runs again whenever netfilter-persistent restores the rules"
else
  echo "FAIL  the unit runs again whenever netfilter-persistent restores the rules"
  failures=$((failures + 1))
fi

if ((failures > 0)); then
  echo "$failures scenario(s) failed"
  exit 1
fi
echo "all firewall scenarios passed"
