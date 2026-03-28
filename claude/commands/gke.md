# /gke — GKE Cluster & Workload Manager

Design, deploy, or troubleshoot GKE workloads and clusters.

## For NEW workloads — produce:
1. **Deployment manifest** — with resource requests/limits, liveness/readiness probes, anti-affinity rules
2. **Service + Ingress** — with GCP HTTP(S) Load Balancer annotations or internal LB
3. **HPA** — Horizontal Pod Autoscaler with CPU/memory or custom metrics
4. **PodDisruptionBudget** — for zero-downtime rolling updates
5. **Workload Identity binding** — `serviceAccountName` + IAM binding commands (never key files)
6. **ConfigMap / Secret** — Secret Manager CSI driver for sensitive values
7. **Namespace RBAC** — least-privilege Role + RoleBinding

## For CLUSTER operations:
- Node pool creation/resizing commands (`gcloud container node-pools`)
- Cluster upgrade strategy (control plane → node pools, surge upgrade config)
- Cost optimization (Spot nodes, committed use, rightsizing)
- Network policy generation

## For DEBUGGING:
- Runbook: CrashLoopBackOff, OOMKilled, Pending pods, ImagePullBackOff
- Useful `kubectl` diagnostic command sequences
- Log query for Cloud Logging

## Output:
- All manifests as separate ```yaml blocks with filename
- `kubectl apply` and `gcloud` commands
- Rollback procedure

---

User input: $ARGUMENTS
