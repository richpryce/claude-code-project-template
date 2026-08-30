#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "== agent instruction audit =="
if ! cmp -s CLAUDE.md <(printf '@AGENTS.md\n'); then
  echo "Audit failed: CLAUDE.md must contain exactly @AGENTS.md followed by one newline."
  exit 1
fi

if ! cmp -s openspec/CLAUDE.md <(printf '@AGENTS.md\n'); then
  echo "Audit failed: openspec/CLAUDE.md must contain exactly @AGENTS.md followed by one newline."
  exit 1
fi

if grep -RIn '\./claude/rules/' AGENTS.md CLAUDE.md .claude README.md GETTING-STARTED.md; then
  echo "Audit failed: found a stale ./claude/rules/ path; use .claude/rules/."
  exit 1
fi

if grep -RInE 'bd init( &&|$)' setup.sh README.md GETTING-STARTED.md .claude/commands docs/workflows; then
  echo "Audit failed: Beads initialization must use --non-interactive --skip-agents."
  exit 1
fi

if grep -REq 'npm (run (dev|build|lint|typecheck|ci|e2e)|test)' \
  AGENTS.md CLAUDE.md GETTING-STARTED.md .claude/commands tests/README.md; then
  echo "Audit failed: canonical instructions contain unverified stack-specific commands."
  exit 1
fi

if grep -REq '\(bd-[^)]*\)|\[Hook\] BLOCKED' \
  AGENTS.md .claude/commands .claude/hooks.json; then
  echo "Audit failed: Claude guidance contains a stale commit convention or misleading blocking claim."
  exit 1
fi

sync_guard_count="$(grep -Fc 'bd dolt remote list --json' .claude/hooks.json)"
if [ "$sync_guard_count" -lt 2 ]; then
  echo "Audit failed: Beads sync reminders must check for a configured Dolt remote."
  exit 1
fi

status_guard_count="$(grep -Fc '\"status\"[[:space:]]*:[[:space:]]*\"in_progress\"' .claude/hooks.json)"
if [ "$status_guard_count" -lt 2 ]; then
  echo "Audit failed: Beads status reminders must accept formatted JSON output."
  exit 1
fi

echo "OK: AGENTS.md is canonical and Claude guidance has no stale commands."

echo

echo "== identity / stale tracker audit =="
if grep -RIn "richard.pryce@guardian.co.uk\|Richard Pryce\|project-template-" . \
  --exclude-dir=.git \
  --exclude=template-workflow.md \
  --exclude=audit-template.sh; then
  echo
  echo "Audit failed: found stale template tracker or identity data."
  exit 1
else
  echo "OK: no stale tracker history or leaked identity markers found."
fi

echo
echo "== placeholder state check =="
if [ -d ./.beads ]; then
  echo "WARNING: template repo contains a .beads directory. Make sure that is intentional."
else
  echo "OK: template repo does not ship a live .beads directory."
fi

echo
echo "== openspec scaffold reminder =="
echo "OpenSpec in the template is scaffold-only until a real artifact is created under openspec/changes/ or openspec/specs/."
