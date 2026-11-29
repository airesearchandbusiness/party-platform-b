#!/usr/bin/env bash
set -euo pipefail
# Add only Party's public ports. Do not flush or change another service's rules.
if ! iptables -C INPUT -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT 2>/dev/null; then
  iptables -A INPUT -p tcp -m multiport --dports 8443,7881 -m comment --comment party-platform -j ACCEPT
fi
if ! iptables -C INPUT -p udp --dport 7882 -m comment --comment party-platform -j ACCEPT 2>/dev/null; then
  party_drop_line=$(iptables -L INPUT -n --line-numbers | awk '$2 == "DROP" && $3 == "udp" {print $1; exit}')
  if [[ -n "$party_drop_line" ]]; then
    iptables -I INPUT "$party_drop_line" -p udp --dport 7882 -m comment --comment party-platform -j ACCEPT
  else
    iptables -A INPUT -p udp --dport 7882 -m comment --comment party-platform -j ACCEPT
  fi
fi
