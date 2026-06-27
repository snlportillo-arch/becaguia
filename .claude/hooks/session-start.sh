#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

if ! claude mcp get playwright >/dev/null 2>&1; then
  claude mcp add -s user playwright npx @playwright/mcp@latest
fi
