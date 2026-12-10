# Author: Novi Sushmita

# Stage 05 · Custom rule

Wazuh ships with thousands of rules, but the ones that fit your own office you write yourself. This stage adds a
rule of my own: a **honeypot account**. The office computers have a login called `it-backup` that no real person
ever uses. Because nobody should ever touch it, any SSH attempt against it is almost certainly an intruder
looking around, so my rule raises it to a high alert while the default rules would log it as just another failed
login.

The lab from Stage 00 must be running, with the one-time rebuild for Stages 02+ done (that is what creates the
`it-backup` account).

## The rule

`local_rules.xml` in this folder:

```xml
<rule id="100100" level="12">
  <if_group>sshd</if_group>
  <field name="dstuser">it-backup</field>
  <description>Honeypot account "it-backup" was targeted over SSH - no real user owns this login.</description>
</rule>
```

In plain words: if an SSH event is about the user `it-backup`, call it level 12. Rule IDs from 100000 up are
reserved for your own rules, so this never clashes with Wazuh's.

## Install it, then trigger it

From the repo root, add the rule to the server:

```bash
bash stage-05-custom-rule/add-rule.sh
```

Wait a minute for the server to come back, then set it off:

```bash
bash stage-05-custom-rule/attack.sh
```

That makes one failed SSH login as `it-backup` from the attacker.

## See it on the dashboard

Open the dashboard, menu **☰** → **Threat Hunting**, time range **Today**, search `office-1`. The top alert is:

| Rule | Level | What it means |
|------|-------|---------------|
| Honeypot account "it-backup" was targeted over SSH (rule 100100) | 12 | my own rule fired |

The same login, without my rule, would have been a quiet level-5 "authentication failed". My rule turned a thing
that hides in the noise into a thing that stands out.

Screenshot for the write-up: the rule 100100 alert for `office-1`, showing level 12 and my description.

## What this shows

Good monitoring is tuned to the place it watches. Writing one small rule turned local knowledge ("nobody uses
`it-backup`") into a detection the default rules could not make on their own.

---

© 2026 Novi Sushmita. All rights reserved.
