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
readonly TCP='-A INPUT -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT'
readonly UDP='-A INPUT -p udp -m udp --dport 7882 -m comment --comment party-platform -j ACCEPT'

if ((EUID != 0)); then
  echo "run as root: sudo bash ${BASH_SOURCE[0]}" >&2
  exit 1
fi

if [[ ${1:-} == --scenario ]]; then
  # Inside the namespace: build the pre-existing rules, run the steps, print the chain.
  # `! command` never trips errexit, so failures are asserted explicitly.
  # shellcheck disable=SC2329  # called from the evaluated steps
  expect_fail() {
    if "$@" >/dev/null 2>&1; then
      echo "expected a failure from: $*" >&2
      exit 1
    fi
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
  'bash "$SCRIPT"; bash "$SCRIPT"' \
  "-P INPUT ACCEPT
$TCP
$UDP"

scenario "udp drop rule: media port goes in front of it" \
  'iptables -A INPUT -p tcp --dport 22 -j ACCEPT
   iptables -A INPUT -p udp -j DROP
   bash "$SCRIPT"; bash "$SCRIPT"' \
  "-P INPUT ACCEPT
-A INPUT -p tcp -m tcp --dport 22 -j ACCEPT
$UDP
-A INPUT -p udp -j DROP
$TCP"

scenario "final reject rule: both rules go in front of it" \
  'iptables -A INPUT -i lo -j ACCEPT
   iptables -A INPUT -j REJECT --reject-with icmp-host-prohibited
   bash "$SCRIPT"; bash "$SCRIPT"' \
  "-P INPUT ACCEPT
-A INPUT -i lo -j ACCEPT
$TCP
$UDP
-A INPUT -j REJECT --reject-with icmp-host-prohibited"

scenario "interface-wide drop with a comment counts as a catch-all" \
  'iptables -A INPUT -i eth0 -m comment --comment "default deny" -j DROP
   bash "$SCRIPT"' \
  "-P INPUT ACCEPT
$TCP
$UDP
-A INPUT -i eth0 -m comment --comment \"default deny\" -j DROP"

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
   bash "$SCRIPT"' \
  "-P INPUT ACCEPT
-A INPUT -s 203.0.113.9/32 -j DROP
-A INPUT -m conntrack --ctstate INVALID -j DROP
-A INPUT -p udp -m udp --dport 53 -j DROP
$TCP
$UDP"

scenario "rule left behind the drop by an earlier version is repositioned" \
  'iptables -A INPUT -p udp -j DROP
   iptables -A INPUT -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT
   iptables -A INPUT -p udp --dport 7882 -m comment --comment party-platform -j ACCEPT
   expect_fail bash "$SCRIPT" --check
   bash "$SCRIPT"
   bash "$SCRIPT" --check >/dev/null' \
  "-P INPUT ACCEPT
$UDP
-A INPUT -p udp -j DROP
$TCP"

scenario "--check fails when a rule is missing and changes nothing" \
  'iptables -A INPUT -p tcp --dport 22 -j ACCEPT
   expect_fail bash "$SCRIPT" --check' \
  "-P INPUT ACCEPT
-A INPUT -p tcp -m tcp --dport 22 -j ACCEPT"

scenario "--remove deletes only Party's rules" \
  'iptables -A INPUT -p tcp --dport 22 -j ACCEPT
   iptables -A INPUT -p udp -j DROP
   bash "$SCRIPT"
   bash "$SCRIPT" --remove; bash "$SCRIPT" --remove' \
  "-P INPUT ACCEPT
-A INPUT -p tcp -m tcp --dport 22 -j ACCEPT
-A INPUT -p udp -j DROP"

scenario "unknown option is rejected without touching the chain" \
  'rc=0; bash "$SCRIPT" --flush 2>/dev/null || rc=$?; [[ $rc -eq 64 ]]' \
  "-P INPUT ACCEPT"

if ((failures > 0)); then
  echo "$failures scenario(s) failed"
  exit 1
fi
echo "all firewall scenarios passed"
