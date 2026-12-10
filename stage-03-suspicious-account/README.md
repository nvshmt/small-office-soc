# Author: Novi Sushmita

# Stage 03 · Suspicious account

A smart attacker does not keep brute-forcing the front door. Once in, they make themselves a quiet way back:
a second account with full powers, or a rule that lets an ordinary user become root without a password. This
stage does both on `office-1` and shows Wazuh catching them.

The lab from Stage 00 must be running. This stage uses the SSH log and the `/etc` watch the agent already has,
so no extra setup beyond the one-time rebuild for Stages 02+.

## Run the attack

From the repo root:

```bash
bash stage-03-suspicious-account/attack.sh
```

It does two things on `office-1`:

- creates `sysbackup`, a new account with **UID 0** (a hidden second root),
- gives the `staff` user **passwordless sudo** by dropping a file in `/etc/sudoers.d`.

## See it on the dashboard

Open the dashboard, menu **☰** → **Threat Hunting**, time range **Today**, search `office-1`:

| Rule | Level | What it means |
|------|-------|---------------|
| New user added to the system (rule 5902) | 8 | the `sysbackup` account was created |
| File added to the system (rule 554) | 5 | the `/etc/sudoers.d/staff` backdoor appeared |
| Integrity checksum changed (rule 550) | 7 | `/etc/passwd` / `/etc/shadow` changed to hold the new account |

The **new user** alert is the headline: user accounts are not created during normal office work, so one
appearing on its own is worth a look. Click it to see the user name and the computer. The file-integrity alerts
show the same event from the file side, which is how an analyst confirms it.

Screenshot for the write-up: the rule 5902 "New user added" alert for `office-1`.

## What this shows

Detection is not only about the break-in; it is about what the attacker does to stay. A new admin account and a
sudo backdoor are classic persistence, and the monitoring names both.

---

© 2026 Novi Sushmita. All rights reserved.
