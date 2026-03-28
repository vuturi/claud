# /pipeline — Pipeline Designer & Health Check

Design a new data pipeline or diagnose an existing one.

## For NEW pipelines — produce:
1. **Architecture diagram** (Mermaid) — source → ingestion → transform → serve
2. **Technology recommendations** with tradeoffs for each layer
3. **DAG skeleton** (Airflow / Prefect / Dagster — ask which)
4. **SLA definition** — freshness target, latency budget
5. **Error handling strategy** — retries, dead-letter queues, alerting
6. **Idempotency design** — safe re-runs, deduplication strategy
7. **Cost estimate** — rough compute/storage estimate

## For EXISTING pipelines — health check:
1. **Bottleneck analysis** — slowest stage, parallelism opportunities
2. **Failure modes** — single points of failure, missing retries
3. **Observability gaps** — missing metrics, logs, or alerts
4. **Technical debt** — hardcoded values, missing tests, undocumented steps
5. **Optimization opportunities** — partitioning, caching, incremental loads

## Output:
- Architecture diagram (Mermaid)
- Actionable recommendations ranked by impact
- Code snippets for key components

---

User input: $ARGUMENTS
