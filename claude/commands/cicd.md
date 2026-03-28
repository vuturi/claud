# /cicd — CI/CD Pipeline Generator

Generate a complete CI/CD pipeline for Cloud Build or GitHub Actions.

## Pipeline Stages (always include):
1. **Lint & format** — ruff/flake8 (Python), eslint (JS/TS), sqlfluff (SQL)
2. **Unit tests** — with coverage threshold (fail if <80%)
3. **Security scan** — Trivy for container images, pip-audit / npm audit for deps
4. **Build** — Docker image tagged with `$COMMIT_SHA` (never `latest` in prod)
5. **Push** — to Artifact Registry (`us-central1-docker.pkg.dev/<project>/...`)
6. **Deploy** — to GKE (via `kubectl set image`) or Cloud Run (`gcloud run deploy`)
7. **Smoke test** — post-deploy health check against `/health` endpoint
8. **Notify** — Slack or email on failure

## Environment Strategy:
- `main` branch → deploy to **prod**
- `develop` branch → deploy to **staging**
- PRs → build + test only, no deploy
- Tags (`v*`) → release pipeline with changelog

## For Cloud Build (`cloudbuild.yaml`):
- Use substitutions for project/region/service name
- Use `secretmanager` steps for secrets
- Include `timeout` per step
- Trigger config snippet

## For GitHub Actions (`.github/workflows/`):
- Separate `ci.yml` (test) and `deploy.yml` (deploy, triggered on merge)
- Use `google-github-actions/auth` with Workload Identity Federation (no key files)
- Cache pip/npm dependencies

## Output:
- Full pipeline YAML file(s) with filename headers
- Required IAM roles / permissions checklist
- Secret Manager secret names to create
- First-time setup commands

---

User input: $ARGUMENTS
