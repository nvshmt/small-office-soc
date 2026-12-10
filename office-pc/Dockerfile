# Author: Novi Sushmita
# An "office computer": Ubuntu with an SSH login (so it can be attacked) and the Wazuh agent
# (so the attack is seen). The agent reports to the Wazuh manager and auto-enrols on first start.
FROM ubuntu:22.04

ARG WAZUH_VERSION=4.14.11

RUN apt-get update && apt-get install -y --no-install-recommends \
      curl gnupg openssh-server rsyslog sudo ca-certificates procps \
 && install -m 0755 -d /etc/apt/keyrings \
 && curl -s https://packages.wazuh.com/key/GPG-KEY-WAZUH | gpg --no-default-keyring --keyring gnupg-ring:/etc/apt/keyrings/wazuh.gpg --import \
 && chmod 644 /etc/apt/keyrings/wazuh.gpg \
 && echo "deb [signed-by=/etc/apt/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" > /etc/apt/sources.list.d/wazuh.list \
 && apt-get update \
 && WAZUH_MANAGER="wazuh.manager" apt-get install -y wazuh-agent=${WAZUH_VERSION}-1 \
 && apt-get clean && rm -rf /var/lib/apt/lists/* \
 && mkdir -p /run/sshd

# tell the Wazuh agent to read the SSH log, so logins and failures reach the server as alerts
RUN printf '%s\n' \
  '<ossec_config>' \
  '  <localfile>' \
  '    <log_format>syslog</log_format>' \
  '    <location>/var/log/auth.log</location>' \
  '  </localfile>' \
  '</ossec_config>' >> /var/ossec/etc/ossec.conf

# a staff login the attacker will try to guess in a later stage
RUN useradd -m -s /bin/bash -g users staff && echo 'staff:Password123' | chpasswd

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
