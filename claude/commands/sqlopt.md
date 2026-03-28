# /sqlopt — SQL Optimizer

Analyze and optimize a SQL query for performance, cost, and readability.

## Analysis Steps:

1. **Parse the query** — identify tables, joins, filters, aggregations, subqueries
2. **Identify anti-patterns:**
   - SELECT * (bloated I/O)
   - Functions on indexed/partition columns in WHERE (partition pruning bypass)
   - Correlated subqueries (N+1 pattern)
   - Implicit type casts
   - CROSS JOINs or cartesian products
   - Missing partition filters
   - Unnecessary DISTINCT
   - ORDER BY without LIMIT

3. **Rewrite the query** — optimized version with comments explaining each change
4. **Execution plan hints** — what to look for in EXPLAIN output
5. **Index/partition recommendations** — what DDL changes would help most
6. **Cost estimate** — rough bytes scanned before vs after (if warehouse known)

## Output:
- Original query (annotated with issues)
- Optimized query
- Explanation of each optimization
- Expected performance improvement (qualitative)

Dialect: auto-detect or specify in $ARGUMENTS (BigQuery / Snowflake / Postgres / Spark / Trino)

---

User input: $ARGUMENTS
