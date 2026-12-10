# Author: Novi Sushmita

# Small Office: Security Monitoring

I set up the kind of security monitoring a small office would use, then I attack that office and watch the
monitoring catch it. The tool is [Wazuh](https://wazuh.com/), an open-source platform that collects what happens on
every computer, raises an alert when something looks wrong, and shows it all on one dashboard. Every attack here runs
against my own lab computers, on my own machine, with no real users or data.

The lab is one small office: a **Wazuh server** (the monitoring), two **office computers** that report to it, and one
**attacker** machine. The project is built in small stages. Stage 00 starts the lab; each later stage runs one attack
and shows how it looks on the dashboard, so the story moves from "the office is being watched" to "the attack was seen,
and then blocked".

## The stages

| Stage | What happens |
|------|---------------|
| 00 · The lab | Start the Wazuh server, two office computers and an attacker. The computers report in and show up on the dashboard. |
| 01 · First alerts | Everyday activity becomes alerts: a login, a new file, a `sudo` command. |
| 02 · Brute force SSH | The attacker guesses an office password; Wazuh flags the repeated failures, then the break-in. |
| 03 · File integrity | A system file is changed quietly; Wazuh reports exactly what changed and when. |
| 04 · Suspicious account | A hidden admin account and a dangerous command; Wazuh raises the alarm. |
| 05 · Vulnerable software | Scan the office computers for software with known security holes. |
| 06 · Custom rule | Write a detection rule of my own and cut down the false alarms. |
| 07 · Active response | Wazuh blocks the attacker's address on its own, right after the attack. |
| 08 · Incident report | Turn the alerts into a short incident report, the way an analyst would. |

## Run it

Wazuh is heavy, so this lab runs in **GitHub Codespaces** on the 16 GB machine, not on a small laptop. Nothing to
install:

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/nvshmt/small-office-soc?quickstart=1)

Pick the **4-core · 16 GB** machine when it asks. When the Codespace opens, the setup step makes the lab's
certificates for you. Then start the whole lab from the repo root:

```bash
docker compose up -d
```

Give it two to three minutes the first time (the Wazuh server has to start up). Then open the **dashboard**: in the
**Ports** tab, open the link for port **443** (accept the browser warning, it is the lab's own certificate) and sign in
with:

```
username: admin
password: SecretPassword
```

You should see the two office computers, `office-1` and `office-2`, reporting as agents. That is Stage 00. Each stage
folder has its own README with the attack to run next against the running lab.

To stop and clean up:

```bash
docker compose down -v
```

## A note on safety

Every attack here runs only against my own lab computers, inside the lab's own network. Doing the same things to a
computer you do not own is illegal. Keep it in the lab.

---

© 2026 Novi Sushmita. All rights reserved.
