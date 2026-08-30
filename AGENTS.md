# Repository Agent Guidance

`AGENTS.md` is the canonical instruction file for every coding agent in this
repository. Claude Code imports it from `CLAUDE.md`; do not duplicate these rules
there.

## Repository mode

This repository starts as a language-agnostic project template.

- If `setup.sh` exists, you are maintaining the template itself. Do not replace
  placeholders with one project's stack or commands.
- If `setup.sh` is absent, this is a generated project. Replace the bracketed
  fields below before feature work and remove instructions that do not apply.
- Never run an example command merely because it appears here. Confirm the
  command exists in the project's manifest, task runner, scripts, or CI first.

## Project

- **Purpose:** [What this project does and for whom]
- **Stack:** [Languages, frameworks, data stores, and material versions]
- **Status:** [Prototype | Active development | Maintenance]

## Commands

Record exact, working commands here after setup. Include required flags and say
where each command must run.

- **Setup:** `[command]`
- **Run locally:** `[command]`
- **Focused tests:** `[command]`
- **Full verification:** `[command]`
- **Lint / format:** `[command]`
- **Typecheck / build:** `[command]`
- **Critical-path / E2E:** `[command]`

For changes to the template itself, run:

```bash
./scripts/audit-template.sh
bash -n setup.sh scripts/audit-template.sh
```

## Sources of truth

- `docs/SPEC.md` records project scope and success criteria.
- `docs/DECISIONS.md` records accepted architectural decisions.
- Active OpenSpec changes under `openspec/changes/` take precedence over the
  corresponding baseline in `openspec/specs/`.
- `plans/current/` may hold temporary execution briefs; it does not override an
  accepted specification or decision.
- `openspec/AGENTS.md` adds scoped instructions for OpenSpec work.

When sources disagree, do not silently choose one. Identify the conflict and
resolve or report it before implementing behavior based on it.

## Working method

1. Inspect the relevant implementation, tests, specifications, and recent
   history before editing.
2. For non-trivial work, write or update a short brief in `plans/current/` with
   acceptance criteria, risks, and the verification plan.
3. Make the smallest coherent change. Follow nearby, current code rather than
   introducing a new pattern without need.
4. Add or update tests at the highest useful level: user-visible scenario or API
   contract first when appropriate, then integration and unit coverage where it
   adds confidence.
5. Run focused checks while iterating, then every applicable completion command
   listed above.
6. Review the final diff for unrelated changes, generated artifacts, secrets,
   debugging output, and documentation drift.
7. Report exact commands and outcomes, plus anything not run or not verified.

## Beads workflow

When Beads is installed and initialized for the generated project, it is the
work tracker:

1. Inspect work with `bd list --json` and `bd ready --json`.
2. Create or select an issue and mark it `in_progress` before implementation.
3. Link non-trivial work to its specification in the issue notes.
4. Use non-interactive commands such as `bd update`; never use `bd edit`.
5. Close the issue only after its acceptance criteria and verification pass.
   Run `bd sync` when a Dolt remote is configured; otherwise report that tracker
   state is local-only rather than treating sync failure as task failure.

If Beads is unavailable or uninitialized, say so. Do not invent issue IDs or
claim tracker updates occurred.

## Boundaries

- Never commit secrets, credentials, private keys, real customer data, or a
  populated `.env` file. Use `.env.example` for names and safe placeholders.
- Do not manually edit generated files, lockfiles, vendored dependencies, or
  generated migration state unless the repository explicitly identifies them
  as authoritative inputs.
- Do not modify `infrastructure/`, deployment configuration, or production data
  without explicit scope and appropriate verification.
- Do not run destructive database, deployment, release, or history-rewriting
  commands without explicit approval.
- Preserve unrelated user changes. Stage and commit only files belonging to the
  current task.
- Update `docs/DECISIONS.md` when an architectural decision changes; do not use
  it as an incident log or a substitute for tests.

## Git and completion

- Follow the repository's established branch and commit conventions. If none
  exist, use a short topic branch and an imperative commit message.
- Keep commits coherent; do not mix unrelated cleanup into the requested change.
- Before committing, inspect `git status --short` and the staged diff.
- Do not rebase, force-push, drop stashes, or prune branches containing work you
  do not own.
- When the task includes a remote branch or pull request, work is not complete
  until the commit is pushed and the remote state has been read back. If
  publication fails, report the blocker and preserve the local work.
- Finish with a concise handoff: changed files, verification results, remote PR
  or branch, blockers, and follow-up work.
