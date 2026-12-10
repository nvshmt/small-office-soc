# Author: Novi Sushmita

# Stage 02 · File integrity

Once an attacker is on a machine, the quiet moves are the dangerous ones: editing a system file, dropping a
scheduled job that calls home, changing who is allowed in. None of that shows up as a failed login. File
integrity monitoring watches the important files and tells you the moment one of them changes, and what changed.

The Wazuh agent on each office computer watches `/etc` in realtime (set up in `office-pc`). `/etc` holds the
system's configuration, so a change there is worth knowing about at once.

The lab from Stage 00 must be running. If you pulled this stage after starting the lab, rebuild the office
computers once (`docker compose up -d --build`).

## Run the attack

From the repo root:

```bash
bash stage-02-file-integrity/attack.sh
```

It does two quiet things on `office-1`:

- appends a fake host entry to `/etc/hosts` (so a name points at the attacker),
- drops a scheduled job in `/etc/cron.d` that would fetch and run a remote script.

## See it on the dashboard

Open the dashboard, menu **☰** → **Threat Hunting**, time range **Today**, and search `office-1`. Within a few
seconds you will see file-integrity alerts:

| Rule | Level | What it means |
|------|-------|---------------|
| File added to the system (rule 554) | 5 | the rogue `/etc/cron.d/backup-helper` appeared |
| Integrity checksum changed (rule 550) | 7 | `/etc/hosts` was modified |

Click the `/etc/hosts` alert. Because the agent monitors `/etc` with `report_changes`, the alert shows the
**exact line that was added**, plus when it changed and on which computer. For a cleaner view of the same thing,
open menu **☰** → **File Integrity Monitoring** and pick `office-1`.

Screenshot for the write-up: the rule 550 alert expanded, showing the changed file and the added line.

## What this shows

A login alert tells you someone got in; file integrity tells you what they did next. The two together are the
start of the story an analyst reconstructs in the incident report (Stage 07).

---

© 2026 Novi Sushmita. All rights reserved.
