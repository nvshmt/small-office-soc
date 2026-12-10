#!/bin/bash
# Author: Novi Sushmita
# Stage 05: install my custom rule on the Wazuh server and reload it. Run from the repo root:
#   bash stage-05-custom-rule/add-rule.sh
set -e

echo "[*] copying the custom rule into the manager..."
docker compose cp stage-05-custom-rule/local_rules.xml wazuh.manager:/var/ossec/etc/rules/local_rules.xml
docker compose exec -T wazuh.manager chown wazuh:wazuh /var/ossec/etc/rules/local_rules.xml

echo "[*] reloading the server so it picks up the rule..."
docker compose restart wazuh.manager

echo
echo "Done. Give the server a minute, then run the trigger:  bash stage-05-custom-rule/attack.sh"
