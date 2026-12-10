# Author: Novi Sushmita

# Stage 04 · Vulnerable software

Not every risk is an attacker typing at a keyboard. Old software with known security holes is a standing
invitation, and most break-ins use a hole that already had a fix. Wazuh keeps an inventory of what is installed
on each computer and checks it against the public list of known vulnerabilities (CVEs), so you find the weak
software before someone else does.

This stage has nothing to run: the office computers are built from a stock Ubuntu image, so they already ship
with packages that have known CVEs. The job here is to read what Wazuh found.

The lab from Stage 00 must be running. The server builds its vulnerability list from a feed it downloads on
start, so the **first** scan can take several minutes after the lab comes up. If the list is empty, wait and
refresh.

## See it on the dashboard

Open the dashboard, menu **☰** → **Vulnerability Detection**. Pick `office-1` (or `office-2`). You will see:

- a count of vulnerabilities by severity (Critical, High, Medium, Low),
- a table of CVEs: the package, the version installed, the CVE number, and a link to the detail.

Sort by severity and open one Critical or High row. It names the exact package and version, the CVE, and what
the fix is (usually: update the package). That is the whole point: the finding comes with the remedy.

To see the raw inventory the scan is built from, open menu **☰** → **Endpoints** → `office-1` → **Inventory
data** → **Packages**.

Screenshot for the write-up: the Vulnerability Detection view for `office-1`, sorted by severity, with the
Critical/High count visible.

## What this shows

Monitoring is not only about catching an attack in progress; it also finds the weak spots an attack would use. A
short list of "patch these first", ranked by severity, is one of the most useful things a small office can get
from a tool like this.

---

© 2026 Novi Sushmita. All rights reserved.
