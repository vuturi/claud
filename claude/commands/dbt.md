# /dbt — dbt Model Generator

Generate production-ready dbt models, tests, and documentation.

## What to produce based on input:

### If given raw SQL or a table description:
1. **Staging model** (`stg_<source>__<table>.sql`) — clean, rename, cast, deduplicate
2. **Intermediate model** (`int_<entity>_<verb>.sql`) — business logic, joins
3. **Mart model** (`fct_<event>.sql` or `dim_<entity>.sql`) — final grain, consumer-ready
4. **schema.yml** — full documentation with column descriptions, dbt tests
5. **sources.yml** — source definition with freshness checks

### dbt Tests to include:
- `not_null` on all critical columns
- `unique` on primary keys
- `accepted_values` on low-cardinality categoricals
- `relationships` for FK integrity
- Custom tests: row count bounds, freshness, distribution checks

### Best Practices Applied:
- Consistent column naming (snake_case, `_at` suffix for timestamps, `is_` prefix for booleans)
- Surrogate keys with `dbt_utils.generate_surrogate_key`
- Incremental strategy with proper `unique_key` and `merge` logic
- Materialization recommendation (view / table / incremental / snapshot)

## Output:
- Complete `.sql` files with Jinja
- `schema.yml` with tests and docs
- `README` section explaining the model

---

User input: $ARGUMENTS
