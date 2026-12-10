#!/bin/bash
# Author: Novi Sushmita
# Start the SSH server and the Wazuh agent, then stay up. The agent name is the container's
# hostname so each office computer shows up under its own name in the dashboard.
set -u

# rsyslog writes SSH logins and failures to /var/log/auth.log, which the Wazuh agent reads.
# It has no "service" script on Ubuntu, so start the daemon directly; a hiccup must not kill the box.
rsyslogd || echo "note: rsyslogd did not start"
service ssh start || echo "note: ssh did not start"
/var/ossec/bin/wazuh-control start || echo "note: wazuh-agent did not start"

# follow the agent log so `docker logs` shows it connecting, and keep the container alive
exec tail -f /var/ossec/logs/ossec.log
