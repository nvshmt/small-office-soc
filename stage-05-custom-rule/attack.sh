#!/bin/bash
# Author: Novi Sushmita
# Stage 05: touch the honeypot account so my custom rule fires. One failed SSH login as
# "it-backup" is enough. Run from the repo root (after add-rule.sh):
#   bash stage-05-custom-rule/attack.sh
set -e

echo "[*] attempting an SSH login as the honeypot account 'it-backup' on office-1..."
docker exec soc-attacker sh -c 'hydra -l it-backup -p any-wrong-password -f ssh://office-1 2>/dev/null; true'

echo
echo "Done. Wazuh should raise a level-12 alert, rule 100100, for office-1 (see this stage README)."
