# /airflow — Airflow DAG Generator

Generate production-ready Airflow DAGs for GCP data pipelines.

## DAG Standards (always apply):
- Use **TaskFlow API** (`@dag`, `@task` decorators) for Python tasks
- Include: `retries=3`, `retry_delay=timedelta(minutes=5)`, `execution_timeout`
- Set `catchup=False` unless backfill is explicitly required
- Add `sla=timedelta(hours=N)` on critical tasks
- Include `on_failure_callback` pointing to alerting function
- Add `doc_md` for DAG and task documentation
- Use `tags` for filtering in the UI (`["data-engineering", "bigquery", "daily"]`)

## GCP Operators to use:
- **BigQuery:** `BigQueryInsertJobOperator` (preferred over deprecated operators)
- **Cloud SQL:** `CloudSQLExecuteQueryOperator` or `CloudSQLImportInstanceOperator`
- **GCS:** `GCSToGCSOperator`, `GCSDeleteObjectsOperator`
- **Dataproc:** `DataprocSubmitJobOperator` (submit Spark jobs)
- **Cloud Run:** `CloudRunExecuteJobOperator` or HTTP call via `SimpleHttpOperator`
- **Pub/Sub:** `PubSubPublishMessageOperator`
- **Branching:** `BranchPythonOperator` with explicit `trigger_rule` settings

## DAG Patterns:

### Incremental BQ Load
- Watermark-based: read `max(updated_at)` from target, filter source
- Partition-based: load by `ds` partition, idempotent

### Full Refresh BQ Load
- Write to staging table → `CREATE OR REPLACE TABLE` → swap

### Spark on Dataproc
- Submit PySpark job to ephemeral Dataproc cluster
- Pass date params via `--properties` or job args

### Cross-system sync (Cloud SQL → BQ)
- Export Cloud SQL → GCS → BQ load job

## Output:
- Complete DAG Python file
- Required Airflow Connections (names + type + fields to configure)
- Required Variables
- Deployment command (`gcloud composer environments run ...`)

---

User input: $ARGUMENTS
