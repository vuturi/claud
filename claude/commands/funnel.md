# /funnel — Conversion Funnel Builder

Build a complete funnel analysis from event data or describe the funnel you want.

## Steps:

1. **Define the funnel** — identify ordered steps (e.g., page_view → add_to_cart → checkout → purchase)
2. **Identify the event table** — ask for schema if not provided (user_id, event_name, event_timestamp columns typical)
3. **Generate the SQL** — use window functions for ordered step matching with configurable time window
4. **Conversion metrics** — step-by-step conversion rates, absolute drop-off counts, median time between steps
5. **Segmentation** — break down by user cohort, device, geography, A/B variant
6. **dbt model** — wrap in a proper dbt mart model with appropriate grain

## Output:
```sql
-- Funnel SQL with comments explaining each CTE
```

Also output:
- Conversion rate table (markdown)
- Suggested indexes/partitions for performance
- Extension: repeat purchase funnel, re-entry funnel variants

---

User input: $ARGUMENTS
