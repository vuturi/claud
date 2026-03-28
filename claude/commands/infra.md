# /infra — Infrastructure as Code Generator (Terraform / GCP)

Generate Terraform or `gcloud` commands for GCP infrastructure.

## Supported Resources:
- **GKE clusters** — Autopilot or Standard, with node pools, Workload Identity, private cluster config
- **Cloud SQL** — PostgreSQL instance, databases, users, private IP, read replicas, backup config
- **BigQuery** — datasets, tables with schema, views, authorized views, row-level security
- **Cloud Run** — service, IAM, domain mapping
- **Artifact Registry** — Docker repository with IAM
- **Cloud Storage** — buckets with lifecycle, versioning, IAM
- **Pub/Sub** — topics, subscriptions, dead-letter topics
- **Secret Manager** — secrets with IAM and replication policy
- **VPC / Networking** — VPC, subnets, firewall rules, VPC peering, Private Service Connect
- **IAM** — service accounts, custom roles, bindings, Workload Identity pools
- **Cloud Monitoring** — alert policies, notification channels, dashboards
- **Dataproc** — cluster for Spark workloads

## Terraform Standards:
- Use `google` and `google-beta` providers
- Remote state in GCS backend
- Variables for project_id, region, environment
- Output key resource IDs and connection strings
- Use `for_each` over `count` for multi-resource loops
- Tag all resources with `environment`, `team`, `managed_by = "terraform"`

## Output:
- `main.tf`, `variables.tf`, `outputs.tf` as separate blocks
- `terraform.tfvars` template
- `gcloud` equivalent commands for quick reference
- `terraform plan` expected output summary
- Required APIs to enable (`gcloud services enable ...`)

---

User input: $ARGUMENTS
