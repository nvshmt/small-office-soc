#!/bin/bash
# Author: Novi Sushmita
# Stage 06: brute-force office-1 again, but this time active response is armed. When Wazuh calls
# it a brute force (rule 2502), office-1 blocks the attacker's address with iptables for two minutes.
# Run from the repo root (after the server config is applied - see this stage README):
#   bash stage-06-active-response/attack.sh
set -e

echo "[*] brute-forcing office-1 again, with active response armed..."
bash stage-01-brute-force-ssh/attack.sh

echo
echo "[*] waiting a few seconds for office-1 to react..."
sleep 6

echo "[*] firewall rule office-1 added against the attacker:"
docker exec soc-office-1 sh -c 'iptables -n -L INPUT 2>/dev/null | grep -i "DROP" || echo "  (no drop rule visible yet - check the active-response log below)"'

echo
echo "[*] office-1 active-response log (last lines):"
docker exec soc-office-1 sh -c 'tail -n 5 /var/ossec/logs/active-responses.log 2>/dev/null || echo "  (empty)"'

echo
echo "The block lasts 120 seconds, then clears on its own. See this stage README."
