#!/bin/bash
# Activity Logger — called by Claude Code hooks
# Usage: activity-log.sh <event> <detail>

LOG="$HOME/.claude/activity.log"
EVENT="$1"
DETAIL="$2"
TIMESTAMP=$(date '+%H:%M:%S')

# Color codes
RESET='\033[0m'
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
RED='\033[0;31m'
MAGENTA='\033[0;35m'
BLUE='\033[0;34m'
DIM='\033[2m'
BOLD='\033[1m'

case "$EVENT" in
  bash)
    echo -e "${DIM}${TIMESTAMP}${RESET} ${YELLOW}⚡ EXEC${RESET}    ${DETAIL}" >> "$LOG"
    ;;
  read)
    echo -e "${DIM}${TIMESTAMP}${RESET} ${CYAN}📖 READ${RESET}    ${DETAIL}" >> "$LOG"
    ;;
  write)
    echo -e "${DIM}${TIMESTAMP}${RESET} ${GREEN}✎  WRITE${RESET}   ${DETAIL}" >> "$LOG"
    ;;
  edit)
    echo -e "${DIM}${TIMESTAMP}${RESET} ${GREEN}✏  EDIT${RESET}    ${DETAIL}" >> "$LOG"
    ;;
  grep)
    echo -e "${DIM}${TIMESTAMP}${RESET} ${BLUE}🔍 GREP${RESET}    ${DETAIL}" >> "$LOG"
    ;;
  glob)
    echo -e "${DIM}${TIMESTAMP}${RESET} ${BLUE}🗂  GLOB${RESET}    ${DETAIL}" >> "$LOG"
    ;;
  agent)
    echo -e "${DIM}${TIMESTAMP}${RESET} ${MAGENTA}${BOLD}🤖 AGENT${RESET}   ${DETAIL}" >> "$LOG"
    ;;
  task)
    echo -e "${DIM}${TIMESTAMP}${RESET} ${MAGENTA}📋 TASK${RESET}    ${DETAIL}" >> "$LOG"
    ;;
  web)
    echo -e "${DIM}${TIMESTAMP}${RESET} ${CYAN}🌐 WEB${RESET}     ${DETAIL}" >> "$LOG"
    ;;
  mcp)
    echo -e "${DIM}${TIMESTAMP}${RESET} ${MAGENTA}🔌 MCP${RESET}     ${DETAIL}" >> "$LOG"
    ;;
  session)
    echo -e "" >> "$LOG"
    echo -e "${DIM}${TIMESTAMP}${RESET} ${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}" >> "$LOG"
    echo -e "${DIM}${TIMESTAMP}${RESET} ${CYAN}⬡  SESSION STARTED${RESET}" >> "$LOG"
    echo -e "${DIM}${TIMESTAMP}${RESET} ${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}" >> "$LOG"
    ;;
  *)
    echo -e "${DIM}${TIMESTAMP}${RESET} ${DIM}○  ${EVENT}${RESET}     ${DETAIL}" >> "$LOG"
    ;;
esac
