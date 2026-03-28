#!/bin/bash
# ─────────────────────────────────────────────────────────────
#  Claude Code — Data Engineering Setup Installer
# ─────────────────────────────────────────────────────────────
set -e

CLAUDE_DIR="$HOME/.claude"
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

echo ""
echo "  Claude Code — Data Engineering Setup"
echo "  ─────────────────────────────────────"
echo ""

# ── Collect user info ─────────────────────────────────────────
read -p "  Your name (for status line): " USER_NAME
USER_NAME="${USER_NAME:-Engineer}"

echo ""
echo "  GCP Project IDs (press Enter to skip and fill in later)"
read -p "  Compute project — dev:  " COMPUTE_DEV
read -p "  Compute project — prod: " COMPUTE_PROD
read -p "  Storage project — dev:  " STORAGE_DEV
read -p "  Storage project — prod: " STORAGE_PROD

echo ""
echo "  MCP Servers (press Enter to skip and fill in later)"
read -p "  GitHub Personal Access Token: " GITHUB_PAT
read -p "  Airflow host URL (e.g. https://airflow.internal): " AIRFLOW_HOST
read -p "  Airflow username: " AIRFLOW_USER
read -s -p "  Airflow password: " AIRFLOW_PASS
echo ""

# ── Create directories ────────────────────────────────────────
echo ""
echo "  Installing..."
mkdir -p "$CLAUDE_DIR/commands"
mkdir -p "$CLAUDE_DIR/catalog"

# ── Copy files ────────────────────────────────────────────────
cp -f "$REPO_DIR/claude/CLAUDE.md"              "$CLAUDE_DIR/CLAUDE.md"
cp -f "$REPO_DIR/claude/statusline-command.sh"  "$CLAUDE_DIR/statusline-command.sh"
cp -f "$REPO_DIR/claude/activity-log.sh"        "$CLAUDE_DIR/activity-log.sh"
cp -rf "$REPO_DIR/claude/commands/"             "$CLAUDE_DIR/commands/"
cp -f "$REPO_DIR/catalog/SOURCES.md"            "$CLAUDE_DIR/catalog/SOURCES.md"
cp -f "$REPO_DIR/catalog/TABLE_TEMPLATE.md"     "$CLAUDE_DIR/catalog/TABLE_TEMPLATE.md"

chmod +x "$CLAUDE_DIR/statusline-command.sh"
chmod +x "$CLAUDE_DIR/activity-log.sh"

touch "$CLAUDE_DIR/activity.log"

# ── Inject user name into statusline ─────────────────────────
sed -i.bak "s/YOUR_NAME/$USER_NAME/g" "$CLAUDE_DIR/statusline-command.sh" && rm "$CLAUDE_DIR/statusline-command.sh.bak"

# ── Write settings.json ───────────────────────────────────────
GITHUB_PAT="${GITHUB_PAT:-REPLACE_WITH_YOUR_PAT}"
AIRFLOW_HOST="${AIRFLOW_HOST:-https://REPLACE_YOUR_AIRFLOW_HOST}"
AIRFLOW_USER="${AIRFLOW_USER:-REPLACE_USERNAME}"
AIRFLOW_PASS="${AIRFLOW_PASS:-REPLACE_PASSWORD}"

cat > "$CLAUDE_DIR/settings.json" << SETTINGS
{
  "model": "sonnet[1m]",
  "theme": "dark",
  "statusLine": {
    "type": "command",
    "command": "bash $CLAUDE_DIR/statusline-command.sh"
  },
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [{"type": "command", "command": "bash $CLAUDE_DIR/activity-log.sh bash \"\$(echo \$CLAUDE_TOOL_INPUT | python3 -c \\\"import sys,json; d=json.load(sys.stdin); print(d.get('command','')[:80])\\\" 2>/dev/null)\""}]
      },
      {
        "matcher": "Read",
        "hooks": [{"type": "command", "command": "bash $CLAUDE_DIR/activity-log.sh read \"\$(echo \$CLAUDE_TOOL_INPUT | python3 -c \\\"import sys,json; d=json.load(sys.stdin); print(d.get('file_path',''))\\\" 2>/dev/null)\""}]
      },
      {
        "matcher": "Write",
        "hooks": [{"type": "command", "command": "bash $CLAUDE_DIR/activity-log.sh write \"\$(echo \$CLAUDE_TOOL_INPUT | python3 -c \\\"import sys,json; d=json.load(sys.stdin); print(d.get('file_path',''))\\\" 2>/dev/null)\""}]
      },
      {
        "matcher": "Edit",
        "hooks": [{"type": "command", "command": "bash $CLAUDE_DIR/activity-log.sh edit \"\$(echo \$CLAUDE_TOOL_INPUT | python3 -c \\\"import sys,json; d=json.load(sys.stdin); print(d.get('file_path',''))\\\" 2>/dev/null)\""}]
      },
      {
        "matcher": "Grep",
        "hooks": [{"type": "command", "command": "bash $CLAUDE_DIR/activity-log.sh grep \"\$(echo \$CLAUDE_TOOL_INPUT | python3 -c \\\"import sys,json; d=json.load(sys.stdin); print(d.get('pattern','')[:60])\\\" 2>/dev/null)\""}]
      },
      {
        "matcher": "Glob",
        "hooks": [{"type": "command", "command": "bash $CLAUDE_DIR/activity-log.sh glob \"\$(echo \$CLAUDE_TOOL_INPUT | python3 -c \\\"import sys,json; d=json.load(sys.stdin); print(d.get('pattern',''))\\\" 2>/dev/null)\""}]
      },
      {
        "matcher": "Agent",
        "hooks": [{"type": "command", "command": "bash $CLAUDE_DIR/activity-log.sh agent \"\$(echo \$CLAUDE_TOOL_INPUT | python3 -c \\\"import sys,json; d=json.load(sys.stdin); print(d.get('description','') or d.get('subagent_type','subagent'))\\\" 2>/dev/null)\""}]
      },
      {
        "matcher": "WebFetch",
        "hooks": [{"type": "command", "command": "bash $CLAUDE_DIR/activity-log.sh web \"\$(echo \$CLAUDE_TOOL_INPUT | python3 -c \\\"import sys,json; d=json.load(sys.stdin); print(d.get('url','')[:80])\\\" 2>/dev/null)\""}]
      }
    ],
    "SessionStart": [
      {
        "hooks": [{"type": "command", "command": "bash $CLAUDE_DIR/activity-log.sh session \"\""}]
      }
    ]
  },
  "mcpServers": {
    "github": {
      "command": "docker",
      "args": ["run", "-i", "--rm", "-e", "GITHUB_PERSONAL_ACCESS_TOKEN", "mcp/github"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "$GITHUB_PAT",
        "GITHUB_DYNAMIC_TOOLSETS": "1"
      }
    },
    "postgres-cloudsql": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-postgres", "postgresql://REPLACE_USER@REPLACE_HOST:5432/REPLACE_DB"],
      "env": {
        "PGPASSWORD": "REPLACE_WITH_PASSWORD"
      }
    },
    "airflow": {
      "command": "uvx",
      "args": ["mcp-server-apache-airflow"],
      "env": {
        "AIRFLOW_HOST": "$AIRFLOW_HOST",
        "AIRFLOW_USERNAME": "$AIRFLOW_USER",
        "AIRFLOW_PASSWORD": "$AIRFLOW_PASS",
        "READ_ONLY": "true"
      }
    },
    "kubernetes": {
      "command": "npx",
      "args": ["mcp-server-kubernetes"],
      "env": {
        "KUBECONFIG": "$HOME/.kube/config",
        "ALLOW_ONLY_NON_DESTRUCTIVE_TOOLS": "true"
      }
    },
    "snyk": {
      "command": "npx",
      "args": ["-y", "snyk@latest", "mcp", "-t", "stdio"]
    },
    "obsidian": {
      "command": "npx",
      "args": ["obsidian-mcp-server"],
      "env": {
        "OBSIDIAN_API_KEY": "REPLACE_WITH_API_KEY_FROM_PLUGIN",
        "OBSIDIAN_BASE_URL": "http://127.0.0.1:27123",
        "OBSIDIAN_VERIFY_SSL": "false"
      }
    },
    "openapi": {
      "command": "npx",
      "args": ["-y", "@ivotoby/openapi-mcp-server", "--transport", "stdio"],
      "env": {
        "API_HEADERS": "{\"Authorization\": \"Bearer REPLACE_TOKEN\"}"
      }
    }
  }
}
SETTINGS

# ── tmux config ───────────────────────────────────────────────
if [ -f "$HOME/.tmux.conf" ]; then
  echo "  ~/.tmux.conf already exists — skipping (backup at ~/.tmux.conf.bak)"
  cp "$HOME/.tmux.conf" "$HOME/.tmux.conf.bak"
fi
cp -f "$REPO_DIR/.tmux.conf" "$HOME/.tmux.conf"

# ── Add `code` function to shell rc ──────────────────────────
SHELL_RC="$HOME/.zshrc"
[ -f "$HOME/.bashrc" ] && SHELL_RC="$HOME/.bashrc"

if ! grep -q "function code()" "$SHELL_RC" 2>/dev/null; then
cat >> "$SHELL_RC" << 'SHELLRC'

# ── Data Engineering Command Center ──────────────────────────
code() {
  local session="de-env"
  if tmux has-session -t "$session" 2>/dev/null; then
    tmux attach -t "$session"
  else
    tmux new-session -d -s "$session" -x "$(tput cols)" -y "$(tput lines)" \; \
      source-file ~/.tmux.conf \; \
      new-window -t "$session" -n "data-eng" \; \
      split-window -h -p 38 \; \
      split-window -v -p 50 \; \
      send-keys -t "$session:data-eng.3" "tail -f ~/.claude/activity.log" Enter \; \
      send-keys -t "$session:data-eng.1" "claude" Enter \; \
      select-pane -t "$session:data-eng.1" \; \
      attach-session -t "$session"
  fi
}
SHELLRC
  echo "  Added 'code' function to $SHELL_RC"
fi

# ── CLAUDE.md: inject GCP project placeholders ────────────────
if [ -n "$COMPUTE_DEV" ]; then
  sed -i.bak "s/YOUR_COMPUTE_PROJECT_DEV/$COMPUTE_DEV/g" "$CLAUDE_DIR/CLAUDE.md" && rm "$CLAUDE_DIR/CLAUDE.md.bak"
fi
if [ -n "$COMPUTE_PROD" ]; then
  sed -i.bak "s/YOUR_COMPUTE_PROJECT_PROD/$COMPUTE_PROD/g" "$CLAUDE_DIR/CLAUDE.md" && rm "$CLAUDE_DIR/CLAUDE.md.bak"
fi
if [ -n "$STORAGE_DEV" ]; then
  sed -i.bak "s/YOUR_STORAGE_PROJECT_DEV/$STORAGE_DEV/g" "$CLAUDE_DIR/CLAUDE.md" && rm "$CLAUDE_DIR/CLAUDE.md.bak"
fi
if [ -n "$STORAGE_PROD" ]; then
  sed -i.bak "s/YOUR_STORAGE_PROJECT_PROD/$STORAGE_PROD/g" "$CLAUDE_DIR/CLAUDE.md" && rm "$CLAUDE_DIR/CLAUDE.md.bak"
fi

echo ""
echo "  ✓ Done. Open a new terminal and type: code"
echo ""
echo "  Next steps:"
echo "  1. Fill in remaining REPLACE_* values in ~/.claude/settings.json"
echo "  2. Register your data sources: /add-source in Claude"
echo "  3. For BigQuery MCP: download googleapis/genai-toolbox binary"
echo "  4. For Rally MCP: contact your Broadcom Subscription Admin"
echo ""
