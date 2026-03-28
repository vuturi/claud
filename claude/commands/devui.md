# /devui — Developer UI Builder

Scaffold or extend internal developer tools and UIs.

## Stack (defaults):
- **Frontend:** React + TypeScript + Vite
- **UI Components:** shadcn/ui (Tailwind-based)
- **Backend API:** FastAPI (Python) deployed on Cloud Run
- **Auth:** Google OAuth via Identity-Aware Proxy (IAP) — no custom auth code
- **Data fetching:** React Query (TanStack Query)
- **State:** Zustand for global, React state for local
- **Deployment:** Cloud Run (backend) + Cloud Storage + CDN (frontend)

## Common Developer Tool Patterns:

### Data Explorer / Query Runner
- SQL editor (Monaco Editor) → BigQuery or Cloud SQL
- Results table with pagination, column sorting, CSV export
- Query history saved to Firestore or Cloud SQL

### Pipeline Dashboard
- Airflow DAG status viewer (calls Airflow REST API)
- Run history, duration trends, failure alerts
- Manual trigger button with confirmation modal

### Schema Browser
- BigQuery/Postgres table catalog viewer
- Column search, lineage graph (D3.js or React Flow)
- Table health badge (freshness, quality score)

### Job Launcher
- Form-based Dataproc / Spark job submission
- Real-time log streaming via SSE or WebSocket
- Job history and cost tracking

### Migration Console
- View pending/applied migrations
- One-click apply with approval workflow
- Diff viewer for migration SQL

## Output:
- Project scaffold with file tree
- Key component code (fully functional, not stub)
- FastAPI route definitions
- `Dockerfile` for Cloud Run backend
- IAP setup instructions
- Local dev setup (`docker-compose.yml`)

---

User input: $ARGUMENTS
