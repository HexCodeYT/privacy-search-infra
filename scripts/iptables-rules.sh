#!/usr/bin/env bash

set -euo pipefail

# Example firewall rules only.
# Review and adapt before applying to a real server.

iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT

iptables -A INPUT -p tcp --dport 22 -j ACCEPT
iptables -A INPUT -p udp --dport 51820 -j ACCEPT
iptables -A INPUT -p tcp --dport 80 -j ACCEPT
iptables -A INPUT -p tcp --dport 443 -j ACCEPT

iptables -A INPUT -i br-sxpub -d 172.31.0.1 -p udp --dport 53 -j ACCEPT
iptables -A INPUT -i br-sxpub -d 172.31.0.1 -p tcp --dport 53 -j ACCEPT

iptables-save > /etc/iptables/rules.v4
