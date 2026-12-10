# Author: Novi Sushmita

# Stage 00 · The lab

This stage brings the whole office online and makes sure the monitoring can see it. Nothing is attacked yet; the goal
is a working lab where the two office computers report to the Wazuh server.

## What is running

| Machine | What it is |
|---------|------------|
| `wazuh.manager` | The Wazuh server. It receives what each computer reports and decides what is an alert. |
| `wazuh.indexer` | Stores the alerts so they can be searched. |
| `wazuh.dashboard` | The web page where you watch everything. |
| `office-1`, `office-2` | Two office computers (Ubuntu with SSH). Each runs a Wazuh agent that reports to the server. |
| `attacker` | A machine with attack tools, for the later stages. It is quiet for now. |

## Start the lab

From the repo root (the top folder, **not** this `stage-00-the-lab` folder):

```bash
cd /workspaces/small-office-soc
docker compose up -d
```

The first start takes two to three minutes while the Wazuh server comes up.

## Check it worked

Open the dashboard (Ports tab, port 443; sign in `admin` / `SecretPassword`). On the front page you should see
**2 agents active**. Under **Agents** you will find `office-1` and `office-2` listed as **Active**.

You can also check from the command line, which is quicker:

```bash
docker compose exec wazuh.manager /var/ossec/bin/agent_control -l
```

It lists both office computers with the status **Active**. That means each computer is reporting to the server, and the
monitoring is ready. Once you see that, the lab is working and you can move on to Stage 01.

## Stop

```bash
docker compose down -v
```

---

© 2026 Novi Sushmita. All rights reserved.
