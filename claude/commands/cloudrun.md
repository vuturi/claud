# /cloudrun — Cloud Run Service Deployer

Design or deploy a Cloud Run service end-to-end.

## For a NEW service — produce:
1. **Dockerfile** — multi-stage, minimal base image (distroless or alpine), non-root user
2. **service.yaml** — Cloud Run service manifest with all config
3. **`gcloud run deploy` command** — with all flags spelled out
4. **Health endpoint** — `/health` and `/ready` implementation stub
5. **IAM setup** — invoker permissions (public / internal / service-to-service)
6. **Workload Identity** — service account + IAM bindings (no key files)
7. **Secret Manager** — mount secrets as volumes or env vars via Secret Manager
8. **Cloud Armor / IAP** — if internal tool, suggest Identity-Aware Proxy setup

## Configuration Defaults:
- `--concurrency 80` (adjust for CPU-bound vs I/O-bound)
- `--min-instances 0` for dev, `--min-instances 1` for prod (cold start)
- `--max-instances` — ask or derive from expected load
- `--cpu 1 --memory 512Mi` baseline (adjust per workload)
- `--timeout 300` for data processing, `30` for APIs
- Region: `us-central1` (unless told otherwise)
- Always: `--no-allow-unauthenticated` for internal services

## For EXISTING service issues:
- Cold start optimization strategies
- Memory / CPU rightsizing from Cloud Monitoring data
- Concurrency tuning guide
- VPC connector setup for Cloud SQL / private resources

## Output:
- Dockerfile
- `service.yaml`
- Deploy commands with explanations
- Required `gcloud` setup commands (enable APIs, create SA, etc.)
- Estimated cost at given traffic level

---

User input: $ARGUMENTS
