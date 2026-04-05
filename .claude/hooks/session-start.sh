#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# This is a pure-markdown skill with no code dependencies.
# Verify that required reference files are present.
SKILL_DIR="${CLAUDE_PROJECT_DIR:-.}"

for f in SKILL.md references/wuxing-tables.md references/shichen-table.md references/dayun-rules.md references/classical-texts.md; do
  if [ ! -f "$SKILL_DIR/$f" ]; then
    echo "ERROR: Required file missing: $f" >&2
    exit 1
  fi
done

echo "bazi-skill: all required files present."
