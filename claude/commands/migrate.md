# /migrate — Database Migration Planner (PostgreSQL / Cloud SQL)

Generate safe, production-ready database migrations.

## For every migration — produce:
1. **UP migration** — the change
2. **DOWN migration** — the exact rollback
3. **Risk assessment:**
   - Lock type acquired (ACCESS EXCLUSIVE, SHARE, etc.)
   - Estimated lock duration on table size (ask for row count if unknown)
   - Zero-downtime flag: YES / NO (with reason if NO)
4. **Pre-migration checklist** — backup snapshot, replication lag check, connection count check
5. **Execution plan** — run during low-traffic window? Can it be batched?

## Zero-Downtime Patterns (apply automatically):
- **Adding NOT NULL column** → add nullable first, backfill, then add constraint
- **Renaming column** → add new column, dual-write, backfill, switch reads, drop old
- **Adding index** → always `CREATE INDEX CONCURRENTLY`
- **Adding FK** → add with `NOT VALID` first, then `VALIDATE CONSTRAINT` separately
- **Dropping column** → ignore in app first, then drop
- **Changing column type** → new column + trigger + backfill + swap pattern

## Migration File Format:
- Flyway: `V<version>__<description>.sql`
- Alembic: `alembic revision --autogenerate -m "<description>"`
- Raw SQL: timestamped filename `YYYYMMDD_HHMMSS_<description>.sql`

## Cloud SQL Specifics:
- Flag operations that require maintenance window on Cloud SQL
- Include `pg_cancel_backend` / `pg_terminate_backend` safety queries
- Connection via Cloud SQL Auth Proxy command

## Output:
- Migration SQL (UP + DOWN)
- Risk matrix table
- Step-by-step execution runbook
- Verification queries (before and after)

---

User input: $ARGUMENTS
