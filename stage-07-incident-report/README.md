# Author: Novi Sushmita

# Stage 07 · Incident report

The alerts from the earlier stages are the raw material; the job of an analyst is to turn them into a short,
clear account a non-expert can act on. This stage pulls the numbers together and writes them up as an incident
report, the way a small SOC would hand one to a manager.

The lab from Stage 00 must be running, and it helps to have run Stages 01-06 first so there is a full story to
report.

## Get the numbers

From the repo root:

```bash
bash stage-07-incident-report/summary.sh
```

It reads the server's alert log and prints how many times each key alert fired: failed logins, the brute force,
the break-in, the file changes, the new account, the honeypot hit. These are the counts the report cites.

## Write the report

`incident-report.md` in this folder is a filled-in example, built from the stages in this project: a summary, a
timeline, findings, the response taken, and recommendations. Open it, drop in the counts from `summary.sh` and the
times, and it reads as a real report. It covers the five things every incident report should answer:

- **What happened** - in one short paragraph a manager understands.
- **When** - a timeline, each line tied to the Wazuh rule that evidences it.
- **What was found** - the findings behind the events (weak password, attempted persistence).
- **What was done** - the response, automatic and manual.
- **What to change** - recommendations so it does not happen again.

Screenshot for the write-up: the `summary.sh` output, and the top of the finished `incident-report.md`.

## What this shows

Monitoring earns its keep at this step. A pile of alerts helps no one; a one-page report that says what happened,
proves it, and says what to fix is the thing a small office actually uses. That is the whole arc of the project:
the office is watched, the attack is seen, the attack is stopped, and the story is written down.

---

© 2026 Novi Sushmita. All rights reserved.
