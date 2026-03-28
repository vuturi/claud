# [SOURCE NAME] — Table Catalog

## Source Info
- **Compute Project (dev/prod):**
- **Storage Project (dev/prod):**
- **BQ Dataset(s):**
- **Cloud SQL Instance/DB:**
- **Shared Storage:** yes/no
- **Owner Team:**
- **Update Frequency:**

---

## Tables

### `table_name`
> One-line business description

| Column | Type | Nullable | Description | Example | PII |
|---|---|---|---|---|---|
| id | INT64 | NO | Primary key | 12345 | No |
| user_id | INT64 | NO | FK to users.id | 9876 | No |
| created_at | TIMESTAMP | NO | Row creation time | 2024-01-15T10:30:00Z | No |

**Grain:** One row per ___
**Primary Key:** `id`
**Partition:** `created_at` (DAY)
**Cluster:** `user_id`
**Freshness SLA:** Updated every ___ hours
**Upstream:** [source system or raw table]
**Downstream:** [tables/dashboards that depend on this]
**Quality Rules:**
- `id` not null, unique
- `created_at` not null, not in future
**Notes:** Any gotchas, known issues, or business rules

---
