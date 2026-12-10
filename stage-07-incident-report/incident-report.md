# Author: Novi Sushmita

# Security Incident Report - Office computer `office-1`

**Analyst:** Novi Sushmita
**Date:** _<fill in>_
**Severity:** High
**Status:** Contained

---

## 1. Summary

An attacker on the office network brute-forced the SSH password of `office-1`, logged in as the `staff` user, and
then tried to make themselves a permanent foothold. The monitoring detected the attack from the first burst of
failed logins through to the break-in and the follow-up activity, and automatically blocked the attacker's
address. No second computer was affected.

## 2. Timeline

Fill the counts in from `bash stage-07-incident-report/summary.sh`.

| When | What happened | Evidence (Wazuh rule) |
|------|---------------|-----------------------|
| _t0_ | Repeated failed SSH logins for `staff` from `172.18.0.3` | 5760, _N_ times |
| _t0_ | Pattern recognised as a brute-force attack | 2502 |
| _t0_ | Correct password found; attacker logged in | 40112 (failures then success) |
| _t1_ | A system file was changed and a rogue scheduled job added in `/etc` | 550, 554 |
| _t2_ | A hidden admin account (`sysbackup`, UID 0) was created | 5902 |
| _t3_ | The attacker probed the honeypot account `it-backup` | 100100 |
| _t1+_ | `office-1` blocked `172.18.0.3` at its firewall for 120s | active response (firewall-drop) |

## 3. Findings

- **Weak password.** The `staff` account used a guessable password and SSH was open on the network, so a word-list
  attack succeeded in under a minute.
- **Persistence attempted.** After the break-in the attacker created a second root-level account and gave `staff`
  passwordless sudo, both aimed at keeping access after the password is changed.
- **Detection worked end to end.** Every step raised an alert on its own, and the file-integrity watch confirmed
  the host-side changes.

## 4. Response taken

- Active response blocked the attacker's address automatically at the moment of detection.
- (Recommended manual steps) Disable the `staff` login, remove the `sysbackup` account and the
  `/etc/sudoers.d/staff` file, and restore `/etc/hosts` and `/etc/cron.d`.

## 5. Recommendations

1. Require strong passwords, and prefer SSH keys over passwords for `staff`.
2. Limit which addresses may reach SSH on the office computers.
3. Keep active response armed so brute-force sources are blocked without waiting for an analyst.
4. Patch the high-severity software found in Stage 04.

---

© 2026 Novi Sushmita. All rights reserved.
