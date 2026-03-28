# Claude Code — Data Engineering Setup

A batteries-included Claude Code configuration for data engineers working on GCP stacks (BigQuery, Cloud SQL/PostgreSQL, Airflow, GKE, Cloud Run).

## What's included

### Custom slash commands
| Command | Purpose |
|---|---|
| `/catalog` | Generate full data catalog entry for any table |
| `/profile` | Data profiling — nulls, cardinality, distributions |
| `/monitor` | Monitoring suite — freshness, volume, quality SQL checks |
| `/funnel` | Conversion funnel SQL from event tables |
| `/lineage` | Upstream/downstream lineage + impact analysis |
| `/sqlopt` | Optimize SQL — BQ cost, PG indexes, anti-patterns |
| `/dbt` | Generate staging → mart dbt models + schema.yml |
| `/airflow` | Production Airflow DAGs targeting BQ/Dataproc/Cloud SQL |
| `/gke` | K8s manifests, Workload Identity, HPA, node pools |
| `/cloudrun` | Dockerfile + service.yaml + deploy commands |
| `/cicd` | Cloud Build or GitHub Actions pipelines |
| `/migrate` | Zero-downtime PostgreSQL migrations (up + down + runbook) |
| `/infra` | Terraform for any GCP resource |
| `/devui` | Scaffold developer tools (React + FastAPI + IAP) |
| `/gen-def` | AI-generate missing table definitions for catalog |
| `/add-source` | Register a new data source in the catalog |

### Other features
- **Live activity log** — streams every Claude tool call (file reads, bash commands, agent spawns) to a tmux pane in real-time
- **tmux layout** — `code` keyword launches Claude + shell + activity log in a split view
- **Data catalog system** — `~/.claude/catalog/` stores all table definitions, project IDs, datasets by source
- **MCP server configs** — pre-wired for GitHub, PostgreSQL, Airflow, Kubernetes, Snyk, Obsidian, OpenAPI

---

## Install

```bash
git clone https://github.com/vuturi/claud.git
cd claud
bash install.sh
```

The installer will prompt you for:
- Your name (for the status line)
- Your GCP project IDs (compute + storage, dev + prod)
- MCP server credentials (GitHub PAT, Airflow host, etc.)

After install, open a new terminal and type:

```bash
code
```

---

## Configure MCP servers

After install, edit `~/.claude/settings.json` and fill in the `REPLACE_*` placeholders:

| Server | What to fill in |
|---|---|
| `github` | Your GitHub Personal Access Token (scopes: `repo`, `read:org`) |
| `postgres-cloudsql` | Cloud SQL connection string + password |
| `airflow` | Airflow host URL, username, password |
| `kubernetes` | Uses `~/.kube/config` automatically |
| `snyk` | Run `snyk auth` in terminal once |
| `obsidian` | Install Local REST API plugin in Obsidian, add API key |

### BigQuery MCP (Google official)
Download the MCP Toolbox binary from [googleapis/genai-toolbox](https://github.com/googleapis/genai-toolbox) and run:
```bash
gcloud auth application-default login
./toolbox --prebuilt bigquery --stdio
```

### Rally MCP
Hosted by Broadcom — a Subscription Admin must enable it via support ticket. No npm package.

---

## Data catalog

Add your data sources to `~/.claude/catalog/SOURCES.md`. For each source, create a `~/.claude/catalog/<source>.md` file using the template at `catalog/TABLE_TEMPLATE.md`.

For tables with no definition, run `/gen-def` and paste the DDL or column names — Claude generates the full definition.

---

## IAM / Roles policy

This setup **never generates `gcloud iam` binding commands**. Instead, it outputs `## IAM Request (raise as ticket)` blocks listing the exact roles needed, for you to submit through your internal process.

---

## Requirements

- macOS or Linux
- [Claude Code CLI](https://code.claude.com) installed
- tmux (`brew install tmux`)
- Docker (for GitHub MCP server)
- `uvx` / `uv` (for Airflow MCP server): `brew install uv`
- Node.js + npx (for other MCP servers)
