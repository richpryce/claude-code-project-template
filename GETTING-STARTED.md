# Getting Started

## Prerequisites

```bash
# Claude Code (native installer)
curl -fsSL https://claude.ai/install.sh | bash

# Beads (task tracking)
npm install -g @beads/bd
# or: brew install beads

# OpenSpec
npm install -g @fission-ai/openspec@latest
```

## Setup

### From template (recommended)

```bash
./setup.sh my-project-name
cd my-project-name
```

This copies the template, initializes Git, and commits the scaffold. When `bd`
is installed it also creates fresh Beads state and installs Beads Git hooks.
Without `bd`, setup prints the deferred initialization command. The template
itself is scaffold only; it should not be treated as a live tracker database.

### Manual setup

```bash
git clone https://github.com/richpryce/claude-code-project-template.git my-project-name
cd my-project-name
rm -rf .git .beads setup.sh
git init
bd init --non-interactive --skip-agents
bd hooks install                     # Install Git hooks
cp .env.example .env      # Edit with your values
```

### Then start Claude Code

```bash
claude
> /brain-dump
```

Share your project idea. Claude will populate `openspec/project.md`, create feature specs in `openspec/specs/`, fill out project docs, and create beads issues linked to each spec.

Until `/brain-dump` or an OpenSpec command creates a real artifact, `openspec/` is only scaffold.

## Daily Workflow

```
1. CHECK      bd list --json / bd ready --json
2. START      bd create "feat: description" -p 1 --json
              bd update <id> --status in_progress
3. BRIEF      plans/current/TEMPLATE.md or docs/templates/task-brief.md
4. WORK       claude  (AI-assisted development)
5. REVIEW     docs/templates/review-prompt.md + scenario checks
6. CHECKPOINT git add [files] && git commit -m "type(scope): description"
              bd sync  # Only when a Dolt remote is configured
7. TEST       Run the exact commands recorded in AGENTS.md
8. FINISH     bd close <id> --reason "Completed" --json
              bd sync  # If configured; push when the workflow requires it
```

## Slash Commands (in Claude Code)

| Command | Purpose |
|---------|---------|
| `/start-bead` | Create/pick a beads issue and start work |
| `/complete-bead` | Run recorded checks, commit, close issue, sync if configured |
| `/checkpoint` | Verify and commit a coherent progress checkpoint |
| `/status` | Show issues, git state, ready tasks |
| `/plan` | Plan before implementing (waits for approval) |
| `/tdd` | Test-driven development cycle |
| `/code-review` | Security and quality review |
| `/brain-dump` | Turn unstructured ideas into docs |

## Beads Commands Reference

| Command | Purpose |
|---------|---------|
| `bd create "msg" -p N --json` | Create issue (priority 1-4) |
| `bd update <id> --status in_progress` | Mark issue active |
| `bd close <id> --reason "msg" --json` | Close issue |
| `bd list --json` | List all issues |
| `bd ready --json` | Show unblocked issues |
| `bd sync` | Sync with a configured Dolt remote |
| `bd update <id> --notes "msg"` | Add notes to issue |
| `bd show <id> --json` | Show issue details |

**Never use `bd edit`** — it opens an interactive editor. Use `bd update` with flags.

## Token Efficiency Tips

- Reference files by path: `src/services/auth.ts:45-60`
- Small, focused requests — one thing at a time
- Break large tasks into steps
- Use `@file` syntax in Claude Code to reference files

## Documentation

- `AGENTS.md` — Canonical project and workflow instructions; fill in the project and command placeholders
- `CLAUDE.md` — Claude Code bridge that imports `AGENTS.md`
- `docs/SPEC.md` — Project specification
- `docs/DECISIONS.md` — Architecture decisions
- `openspec/specs/` — Feature specifications
- `docs/workflows/template-workflow.md` — intended bootstrap + delivery workflow and self-audit checks
- `docs/templates/task-brief.md` — reusable execution brief
- `docs/templates/review-prompt.md` — reusable review prompt
- `docs/templates/scenario-test.md` — scenario-based verification template
- `plans/current/TEMPLATE.md` — active-plan starting point for non-trivial tasks
