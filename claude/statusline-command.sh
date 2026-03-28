#!/usr/bin/env bash
# Data Engineering Command Center - Status Line for Claude Code

input=$(cat)

model=$(echo "$input" | jq -r '.model.display_name // "UNKNOWN"')
cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // "?"')
dir=$(basename "$cwd")
used_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
remaining_pct=$(echo "$input" | jq -r '.context_window.remaining_percentage // empty')
vim_mode=$(echo "$input" | jq -r '.vim.mode // empty')

if [ -n "$used_pct" ]; then
  used_int=$(printf '%.0f' "$used_pct")
  remaining_int=$(printf '%.0f' "$remaining_pct")
  ctx_segment="CTX ${used_int}% USED | ${remaining_int}% FREE"
else
  ctx_segment="CTX INITIALIZING"
fi

vim_segment=""
[ -n "$vim_mode" ] && vim_segment=" | VIM:${vim_mode}"

five_pct=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
week_pct=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // empty')
rate_segment=""
[ -n "$five_pct" ] && rate_segment=" | 5H:$(printf '%.0f' "$five_pct")%"
[ -n "$week_pct" ] && rate_segment="${rate_segment} 7D:$(printf '%.0f' "$week_pct")%"

printf '\033[36m⬡ DATA ENGINEERING\033[0m  \033[33mENGINEER:\033[0m YOUR_NAME  \033[33mMODEL:\033[0m %s  \033[33mDIR:\033[0m %s  \033[33m%s\033[0m%s%s' \
  "$model" "$dir" "$ctx_segment" "$vim_segment" "$rate_segment"
