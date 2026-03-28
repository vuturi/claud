# /gen-def — AI Table Definition Generator

Generate a complete catalog entry for a table with no existing definition, then save it to the appropriate source catalog file.

## Process:

1. **Identify the source** — match table name against SOURCES.md to find the right source file
2. **Gather signals** — use any of:
   - DDL / CREATE TABLE statement (best)
   - Sample rows (paste directly)
   - Column names only (minimum viable)
   - Query output with headers
3. **Generate the full definition:**
   - Business description (infer from column names, naming patterns, source system context)
   - Column-level descriptions with inferred semantic types
   - PII flag based on column name patterns (email, phone, name, address, ssn, ip, etc.)
   - Grain statement (what does one row represent?)
   - Inferred partitioning and clustering candidates
   - Freshness SLA estimate based on naming patterns (e.g., `_daily` suffix → daily)
   - Likely upstream sources and downstream consumers
   - Suggested dbt tests / data quality rules
4. **Confidence markers** — mark inferred fields with `[AI-inferred]` so they can be validated
5. **Output the markdown block** ready to paste into the source catalog file

## Output format:
The exact markdown block matching TABLE_TEMPLATE.md format, ready to copy-paste into `~/.claude/catalog/<source>.md`

Also output a one-line summary of what this table likely does (for SOURCES.md registration).

---

User input: $ARGUMENTS
