#!/bin/bash
# Author: Novi Sushmita
# Start the SSH server and the Wazuh agent, then stay up. The agent name is the container's
# hostname so each office computer shows up under its own name in the dashboard.
set -e

# rsyslog writes SSH logins and failures to /var/log/auth.log, which the Wazuh agent reads
service rsyslog start
service ssh start
/var/ossec/bin/wazuh-control start

# follow the agent log so `docker logs` shows it connecting, and keep the container alive
exec tail -f /var/ossec/logs/ossec.log
