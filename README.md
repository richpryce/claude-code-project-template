# Claude Code Project Template

A ready-to-use project template for building software with [Claude Code](https://code.claude.com/docs/en/setup). It gives Claude structured rules, slash commands, git hooks, and a fresh issue-tracking workflow so you can go from idea to working code in a single session.

## What's Included

- **AGENTS.md** -- Canonical cross-agent project instructions, commands, boundaries, and workflow
- **CLAUDE.md** -- A one-line Claude Code import of `AGENTS.md`, preventing duplicated guidance
- **Slash commands** -- `/brain-dump`, `/start-bead`, `/plan`, `/tdd`, `/checkpoint`, `/complete-bead`, `/code-review`, `/status`
- **Beads issue tracking** -- Fresh Git-backed task tracking when `bd` is installed
- **Hooks** -- Automated reminders and guardrails around issue tracking and review
- **Rules** -- Agent behavior, coding style, security, and testing standards in `.claude/rules/`
- **OpenSpec** -- Lightweight feature specification workflow in `openspec/`
- **Doc templates** -- `SPEC.md` and `DECISIONS.md` for project specs and architecture decisions
- **Execution templates** -- Task brief, review prompt, scenario test, plan, and PR templates

## Prerequisites

- [Claude Code](https://code.claude.com/docs/en/setup) (`curl -fsSL https://claude.ai/install.sh | bash`)
- [Beads](https://github.com/steveyegge/beads) (`npm install -g @beads/bd` or `brew install beads`)
- [OpenSpec](https://openspec.dev/) (`npm install -g @fission-ai/openspec@latest`)

## Quick Start

### 1. Create your project

```bash
./setup.sh my-project
cd ~/my-project
```

This copies the template, initializes Git, and commits the scaffold. When `bd`
is installed it also creates fresh Beads state and installs Beads Git hooks;
otherwise setup prints the deferred initialization command. The template repo
itself does **not** ship canonical issue history.

### 2. Start Claude Code and describe your idea

```bash
claude
> /brain-dump
```

The `/brain-dump` command walks you through describing your project. Claude will populate `openspec/project.md`, create feature specs, fill out docs, and create beads issues for each piece of work.

> Optional: if you prefer the native OpenSpec workflow, run `openspec update` and use `/opsx:propose` for spec-first change proposals.

OpenSpec ships here as scaffold only. It becomes "real" once `/brain-dump` or an OpenSpec command creates an actual artifact under `openspec/changes/` or `openspec/specs/`.

### 3. Start building

```bash
> /start-bead
```

Claude picks up an issue, marks it in-progress, and starts working. When you're done:

```bash
> /complete-bead
```

This runs the project's recorded verification commands, commits, closes the
issue, and syncs when a Dolt remote is configured.

## Project Structure

```
AGENTS.md                # Canonical instructions for all coding agents
CLAUDE.md                # Claude Code bridge: @AGENTS.md
GETTING-STARTED.md      # Detailed setup and workflow reference
docs/
  SPEC.md               # Project specification (fill in or use /brain-dump)
  DECISIONS.md           # Architecture decision log
  templates/            # Reusable task/review/scenario templates
plans/
  current/              # Active task briefs and execution plans
openspec/
  CLAUDE.md             # Claude bridge to scoped OpenSpec instructions
  AGENTS.md             # Scoped OpenSpec instructions for coding agents
  project.md            # Project context (identity, stack, constraints)
  specs/                # Feature specifications
  changes/              # Change proposals for existing features
.github/
  pull_request_template.md  # PR summary + verification checklist
.claude/
  commands/             # Slash commands (/start-bead, /tdd, etc.)
  rules/                # Auto-loaded rules (behavior, style, security, testing)
  hooks.json            # Automated hooks (beads reminders, console.log warnings)
src/                    # Source code
examples/               # Known-good patterns and implementation recipes
tests/                  # Test files (mirrors src/ structure)
  unit/                 # Unit tests
  integration/          # Integration tests
  scenarios/            # Scenario / critical-path verification
infrastructure/         # Deployment configs
.env.example            # Environment variable template
```

## Slash Commands

| Command | What it does |
|---------|-------------|
| `/brain-dump` | Turn an unstructured idea into specs, docs, and issues |
| `/start-bead` | Pick or create a beads issue and start work |
| `/complete-bead` | Run recorded checks, commit, close the issue, and sync if configured |
| `/checkpoint` | Verify and commit a coherent progress checkpoint |
| `/plan` | Design an approach and wait for your approval before coding |
| `/tdd` | Test-driven development cycle (red/green/refactor) |
| `/code-review` | Security and quality review of recent changes |
| `/status` | Show issues, git state, and ready tasks |

## Workflow

The template supports a simple loop:

1. **Pick work** -- `bd ready` shows unblocked issues, or create one with `bd create`
2. **Start** -- `bd update <id> --status in_progress`
3. **Brief & plan** -- Fill out `plans/current/TEMPLATE.md` or `docs/templates/task-brief.md` for non-trivial work
4. **Build** -- Write code with Claude and make atomic commits.
5. **Review & verify** -- Use `docs/templates/review-prompt.md` and scenario checks before merge
6. **Finish** -- Run the recorded checks, close the issue, sync if configured, and publish when required

Hooks automatically warn you if you try to edit code or commit without an active issue.

## Customising the Template

After running `setup.sh`, make it yours:

- **AGENTS.md** -- Update the project overview, stack, and exact commands; remove inapplicable rules
- **CLAUDE.md** -- Leave as `@AGENTS.md` unless Claude genuinely needs a separate root instruction
- **docs/SPEC.md** -- Fill in your project specification (or let `/brain-dump` do it)
- **openspec/project.md** -- Set your project identity, tech stack, and constraints
- **.claude/rules/** -- Adjust coding style, security, or testing rules to match your preferences
- **.env.example** -- Add your project's environment variables
- **docs/workflows/template-workflow.md** -- Review the intended setup, delivery loop, and template self-audit checks
- **docs/templates/** -- Tailor the task brief, review prompt, and scenario templates to your stack
- **examples/** -- Add working patterns you want future agents to reuse

## Manual Setup

If you prefer not to use `setup.sh`:

```bash
git clone https://github.com/richpryce/claude-code-project-template.git my-project
cd my-project
rm -rf .git .beads setup.sh
git init
bd init --non-interactive --skip-agents && bd hooks install
cp .env.example .env
```

If you copy the directory instead of cloning it, copy **this repo root** directly—there is no nested `project-template/` directory.

## Workflow Documentation

- `GETTING-STARTED.md` — setup and daily usage
- `docs/workflows/template-workflow.md` — bootstrap, OpenSpec + Beads workflow, and template self-audit checks
- `docs/templates/task-brief.md` — brief for non-trivial work
- `docs/templates/review-prompt.md` — reusable adversarial review prompt
- `docs/templates/scenario-test.md` — critical-path scenario template
