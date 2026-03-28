# /add-source — Register a New Data Source

Register a new source system in the catalog with all its project, dataset, and table details.

## Process:

1. **Collect source details** from user input:
   - Source name (slug, e.g., `crm`, `payments`, `events`)
   - Type: operational-db | warehouse | streaming | external-api | file
   - Compute project IDs (dev + prod)
   - Storage project IDs (dev + prod)
   - Shared storage: yes/no
   - BQ dataset names + descriptions
   - Cloud SQL instance + database name (if applicable)
   - Accessible tables (all, or specific list)

2. **Generate the SOURCES.md entry** — formatted block to add under `## REGISTERED SOURCES`

3. **Create the catalog file** — generate `~/.claude/catalog/<source-name>.md` with:
   - Source info header filled in
   - A stub table entry for each known table (or empty if table list unknown)
   - Mark any AI-inferred descriptions with `[AI-inferred]`

4. **For each table listed** — auto-generate definitions using the same logic as `/gen-def`

## Output:
- SOURCES.md entry block (paste-ready)
- Full catalog file content for `~/.claude/catalog/<source-name>.md`
- List of tables that still need DDL/sample data for validation

---

User input: $ARGUMENTS
