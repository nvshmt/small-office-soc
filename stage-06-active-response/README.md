# Author: Novi Sushmita

# Stage 06 · Active response

Detecting an attack is good; stopping it without waiting for a human is better. Active response lets Wazuh run a
command the moment a rule fires. Here, when the server sees a brute force (rule 2502), it tells the computer that
saw it to block the attacker's address with its firewall, for two minutes, automatically.

## How it is set up

The server config (`config/wazuh_cluster/wazuh_manager.conf`) already has this armed:

```xml
<active-response>
  <command>firewall-drop</command>
  <location>local</location>
  <rules_id>2502</rules_id>
  <timeout>120</timeout>
</active-response>
```

`firewall-drop` is a script that ships with the agent; it adds an iptables rule to drop the attacker's address and
removes it again after the timeout. The office computers are given the `NET_ADMIN` capability in
`docker-compose.yml` so they are allowed to change their own firewall.

If you pulled this stage after starting the lab, apply the two changes once:

```bash
docker compose up -d --build         # office computers get iptables + NET_ADMIN
docker compose restart wazuh.manager   # server loads the active-response rule
```

## Run the attack

From the repo root:

```bash
bash stage-06-active-response/attack.sh
```

It runs the Stage 01 brute force again, waits a moment, then prints what `office-1` did back:

- the **iptables DROP** rule it added against the attacker's address (`172.18.0.3`),
- the last lines of the agent's **active-response log**.

If the brute force detects as a break-in, hydra may already find the password before the block lands; the point
is that straight after, new connections from the attacker are dropped. Run the attack a second time and it stalls,
because the attacker is now blocked.

## See it on the dashboard

Open the dashboard, menu **☰** → **Threat Hunting**, time range **Today**, search `office-1`. Alongside the
brute-force alert you will see an **active response** entry showing the `firewall-drop` command ran. The story on
one screen: attack seen, attacker blocked.

Screenshot for the write-up: the terminal output of `attack.sh` showing the DROP rule against `172.18.0.3`, and
the active-response alert on the dashboard.

> Note: blocking with iptables depends on the container being allowed to change its firewall. If no DROP rule
> shows, check the active-response log the script prints: a line calling `firewall-drop` means the response ran.

## What this shows

This is the step from watching to defending. The same detection that raised the alert now also acts on it, in
seconds, with no analyst awake. For a small office with no night shift, that is the difference between a logged
attack and a stopped one.

---

© 2026 Novi Sushmita. All rights reserved.
