# /monitor — Pipeline & Data Quality Monitoring Setup

Generate a complete monitoring suite for a table, pipeline, or data product.

## Monitoring Dimensions to Cover:

### CRITICAL (page immediately)
- [ ] Freshness: table not updated within SLA window
- [ ] Volume anomaly: row count drops >50% vs 7-day avg
- [ ] Pipeline failure: DAG/job failed or timed out
- [ ] Schema change: unexpected column add/drop/type change

### WARNING (alert, no page)
- [ ] Null rate spike: null% increases >10pp vs baseline
- [ ] Duplicate rate: primary key uniqueness violated
- [ ] Referential integrity: orphaned foreign keys detected
- [ ] Distribution shift: value distribution outside expected range

### INFO (log only)
- [ ] Row count trend (daily)
- [ ] Processing time trend
- [ ] Cost estimate for query/job

## Output Format:
1. SQL monitoring queries for each check
2. dbt test YAML config (if applicable)
3. Alerting thresholds with reasoning
4. Runbook: what to do when each alert fires
5. Grafana/dashboard panel suggestions

---

User input: $ARGUMENTS
