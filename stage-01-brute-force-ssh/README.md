# Author: Novi Sushmita

# Stage 01 · Brute force SSH

An attacker who knows an office computer has SSH open will often just try password after password until
one works. This stage does exactly that against `office-1`, and shows how the monitoring turns that burst of
failed logins into an alert, then catches the moment the attacker gets in.

The lab from Stage 00 must be running (`docker compose up -d` from the repo root). If you rebuilt the lab for
this stage, give the agents a minute to reconnect.

## Run the attack

From the repo root:

```bash
bash stage-01-brute-force-ssh/attack.sh
```

The attacker tries a list of common passwords for the user `staff` on `office-1`. Most are wrong; the last one
is right, so you will see hydra finish with a line like:

```
[22][ssh] host: office-1   login: staff   password: Password123
```

That is the break-in. Every try, right or wrong, was logged on `office-1` and sent to the Wazuh server.

## See it on the dashboard

Open the dashboard, then the menu **☰** → **Threat Hunting** (older versions call it **Security events**). Set the
time range to **Today** (top right) and type `office-1` in the search bar.

You will see three things, newest at the top:

| Rule | Level | What it means |
|------|-------|---------------|
| sshd: authentication success (rule 5715) | 3 | the attacker got in with the right password |
| User missed the password more than one time (rule 2502) | 10 | Wazuh joined the many failures into one brute-force alert (MITRE T1110) |
| sshd: authentication failed (rule 5760) | 5 | each wrong password, one line per try |

The **brute force** alert (rule 2502, level 10) is the one that matters: a single wrong password is nothing, but
Wazuh counts the burst and raises the alarm. Click any alert to see the agent, the attacker's address and the
exact log line it came from.

Screenshot for the write-up: the Threat Hunting list showing the brute-force alert and the failed logins for
`office-1`.

## What this shows

The attack left a clear trail, and the monitoring caught it on its own. In Stage 07 the attacker's address gets
blocked automatically; for now the point is that the attack is visible.

---

© 2026 Novi Sushmita. All rights reserved.
