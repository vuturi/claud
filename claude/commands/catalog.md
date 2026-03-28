# /catalog — Data Catalog Generator

Given a table name, DDL, or sample data, generate a complete data catalog entry.

## What to produce:

1. **Table Summary** — one-line business description
2. **Schema Table** — column name, data type, nullable, description, example value, PII flag
3. **Data Profile** — estimated cardinality, update frequency, row count estimate
4. **Relationships** — FK relationships and join keys to other tables
5. **Quality Rules** — suggested dbt tests or Great Expectations checks
6. **Lineage** — upstream sources and downstream consumers (ask if unknown)
7. **Tags** — domain, sensitivity level, data product owner

## Instructions:
- If only a table name is provided, ask for DDL or sample rows
- Flag columns that look like PII (email, phone, ssn, ip_address, name, etc.)
- Suggest partitioning and clustering keys for warehouse optimization
- Output the schema as a markdown table

---

User input: $ARGUMENTS
