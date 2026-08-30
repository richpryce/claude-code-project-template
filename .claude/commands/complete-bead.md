# Complete Bead

Finish the current task, run the project's real quality gates, and close the
Beads issue.

## Instructions

1. Find the in-progress issue:
   ```bash
   bd list --json
   ```
   If none exists, suggest `/start-bead`.

2. Read the exact commands in the `Commands` section of `AGENTS.md`. If its
   placeholders are unresolved, derive the real commands from manifests and CI,
   record them in `AGENTS.md`, and do not substitute generic `npm` commands.
   Run the smallest relevant checks, followed by every required final gate.

3. Confirm evidence appropriate to the change is present:
   - acceptance, scenario, or contract evidence for changed user-visible behavior;
   - focused integration or unit tests for changed logic;
   - build, lint, type, migration, or security checks required by the project.

4. Review the working tree:
   ```bash
   git status --short
   git diff --check
   git diff --stat
   ```

5. If checks pass, stage only task-owned files, create an atomic commit, and
   close the issue:
   ```bash
   git add [specific files]
   git commit -m "type(scope): description"
   bd close [id] --reason "Completed" --json
   ```
   Run `bd sync` only when a Dolt remote is configured. Push only when the task
   or repository workflow requires publishing the branch.

6. If checks fail, show the exact failures, fix them or report the blocker, and
   do not close the issue.

## Human-in-the-loop

Before closing, provide a concise checkpoint summary covering changes,
verification evidence, risks, and anything not verified. Wait for approval when
this is an explicit phase boundary.

## Forbidden

Never use `git add -A`; it can stage secrets or unrelated work. Stage specific
files by name.
