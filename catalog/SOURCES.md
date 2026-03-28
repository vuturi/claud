# Data Source Registry

## How to use
Each source system lists its GCP project IDs (compute + storage), environments, datasets, and table scope.
Claude reads this file before generating any SQL, pipeline code, or schema references.
Where a table has no definition, Claude generates one and it gets added to the relevant source file.

---

## SOURCE TEMPLATE (copy to add a new source)

```
### SOURCE: <source-name>
- **Type:** [operational-db | warehouse | streaming | external-api | file]
- **Compute Project (dev):** <gcp-project-id>
- **Compute Project (prod):** <gcp-project-id>
- **Storage Project (dev):** <gcp-project-id>
- **Storage Project (prod):** <gcp-project-id>
- **Shared Storage:** [yes | no]
- **BQ Dataset(s):** <dataset_name> — [description]
- **Cloud SQL Instance:** <instance-name> — <db-name>
- **Accessible Tables:** [all | list specific tables]
- **Definition File:** catalog/<source-name>.md
```

---

## REGISTERED SOURCES

<!-- Add your sources below this line -->
<!-- Example entries are commented out — uncomment and fill in -->

<!--
### SOURCE: crm
- **Type:** operational-db
- **Storage Project (dev):** my-storage-dev
- **Storage Project (prod):** my-storage-prod
- **Shared Storage:** yes
- **BQ Dataset(s):** crm_raw, crm_clean
- **Accessible Tables:** customers, orders, events
- **Definition File:** catalog/crm.md

### SOURCE: payments
- **Type:** operational-db
- **Storage Project (dev):** payments-dev
- **Storage Project (prod):** payments-prod
- **Shared Storage:** no
- **BQ Dataset(s):** payments_raw
- **Cloud SQL Instance:** payments-pg-prod — payments_db
- **Accessible Tables:** transactions, refunds, chargebacks
- **Definition File:** catalog/payments.md
-->
