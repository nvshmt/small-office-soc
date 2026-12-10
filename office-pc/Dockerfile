# Author: Novi Sushmita
# An "office computer": Ubuntu with an SSH login (so it can be attacked) and the Wazuh agent
# (so the attack is seen). The agent reports to the Wazuh manager and auto-enrols on first start.
FROM ubuntu:22.04

ARG WAZUH_VERSION=4.14.11

RUN apt-get update && apt-get install -y --no-install-recommends \
      curl gnupg openssh-server rsyslog sudo ca-certificates procps iptables \
 && install -m 0755 -d /etc/apt/keyrings \
 && curl -s https://packages.wazuh.com/key/GPG-KEY-WAZUH | gpg --no-default-keyring --keyring gnupg-ring:/etc/apt/keyrings/wazuh.gpg --import \
 && chmod 644 /etc/apt/keyrings/wazuh.gpg \
 && echo "deb [signed-by=/etc/apt/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" > /etc/apt/sources.list.d/wazuh.list \
 && apt-get update \
 && WAZUH_MANAGER="wazuh.manager" apt-get install -y wazuh-agent=${WAZUH_VERSION}-1 \
 && apt-get clean && rm -rf /var/lib/apt/lists/* \
 && mkdir -p /run/sshd

# Tell the Wazuh agent what to watch, so attacks reach the server as alerts:
#   - /var/log/auth.log : SSH logins and failures (stages 01, 03, 05)
#   - /etc in realtime   : file-integrity monitoring, reports what changed (stage 02)
RUN printf '%s\n' \
  '<ossec_config>' \
  '  <localfile>' \
  '    <log_format>syslog</log_format>' \
  '    <location>/var/log/auth.log</location>' \
  '  </localfile>' \
  '  <syscheck>' \
  '    <directories realtime="yes" report_changes="yes" check_all="yes">/etc</directories>' \
  '  </syscheck>' \
  '</ossec_config>' >> /var/ossec/etc/ossec.conf

# a staff login the attacker will try to guess (stage 01)
RUN useradd -m -s /bin/bash -g users staff && echo 'staff:Password123' | chpasswd

# a honeypot account for the custom rule (stage 05): no real person ever uses it,
# so any SSH attempt against it should raise a high alert
RUN useradd -m -s /bin/bash -g users it-backup && echo 'it-backup:S3cr3t-unused-9f2' | chpasswd

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
