# /lineage — Data Lineage Tracer

Trace the full upstream and downstream lineage for a table, column, or metric.

## What to produce:

### Upstream (Where does data come from?)
- Source systems and ingestion method
- Raw → Staging → Intermediate → Mart transformation path
- Each transformation step with SQL logic summary
- Latency at each hop

### Downstream (Who depends on this?)
- Tables/views that read from this table
- Dashboards, reports, or ML models consuming this
- Who is on-call / who to notify if this breaks

### Column-Level Lineage (if requested)
- Trace a specific column through all transformations
- Highlight where it gets renamed, cast, filtered, or aggregated

### Impact Analysis
- If I drop/rename/change this column — what breaks?
- Severity matrix: CRITICAL (dashboard/pipeline) / MEDIUM (analytics) / LOW (ad-hoc)

## Output:
- Mermaid flowchart of the lineage graph
- Dependency table (upstream and downstream)
- Impact assessment checklist

---

User input: $ARGUMENTS
