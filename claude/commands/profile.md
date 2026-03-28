# /profile — Dataset Profiler

Generate a full data profiling report for a table or query result.

## Profiling Dimensions:

### Table-Level
- Row count, estimated size, partition count
- Last updated timestamp
- Duplicate row count

### Column-Level (for each column)
- Data type and inferred semantic type (date, ID, category, measure, free text)
- Null count & null rate
- Distinct count & cardinality ratio
- Min, max, mean, median, stddev (numeric)
- Top-10 most frequent values + frequency %
- Sample values (5 examples)
- Anomaly flags: constant columns, all-null columns, high-cardinality strings, suspicious ranges

### Relationships
- Potential join keys (high cardinality, no nulls, integer or UUID pattern)
- Potential FK candidates (columns whose values are a subset of another table)

## Output:
- Markdown profiling report
- SQL to generate the profile (dialect-aware)
- Data quality score (0–100) with breakdown
- Top 5 recommended actions

---

User input: $ARGUMENTS
