#!/bin/bash
# Author: Novi Sushmita
# Stage 07: pull the numbers an analyst needs for the incident report straight from the Wazuh
# server's alert log. Run from the repo root:
#   bash stage-07-incident-report/summary.sh
set -e

echo "Alerts on record for this lab (counts from the server):"
echo

docker compose exec -T wazuh.manager sh -c '
A=/var/ossec/logs/alerts/alerts.json
for pair in \
  "5760:SSH failed logins" \
  "2502:Brute force detected" \
  "40112:Break-in (many fails then success)" \
  "550:System file changed (/etc)" \
  "554:New file in /etc" \
  "5902:New user account added" \
  "100100:Honeypot account targeted" ; do
    id=${pair%%:*}; label=${pair#*:}
    n=$(grep -c "\"id\":\"$id\"" "$A" 2>/dev/null || true)
    [ -z "$n" ] && n=0
    printf "  %-38s %s\n" "$label" "$n"
done
'

echo
echo "Use these numbers to fill in incident-report.md in this folder."
