# TDD (Outside-In)

Use outside-in TDD to prove changed behavior first, then implement inward.

## Instructions

1. **Define the outcome** — State the observable behavior and acceptance criteria.
2. **Red at the boundary** — Add the smallest useful failing scenario, contract,
   integration, or acceptance test for that behavior.
3. **Green with a thin slice** — Implement the minimum end-to-end change that
   makes the boundary test pass.
4. **Add focused tests** — Reproduce edge cases and error paths at the narrowest
   useful level before implementing them.
5. **Green** — Implement only enough internal logic to pass.
6. **Refactor** — Improve the design while all relevant tests remain green.
7. **Verify** — Run the repository's required final gates.

## Commands

Read the exact setup, focused-test, full-test, lint, type-check, build, and
coverage commands from `AGENTS.md` and the repository's manifests or CI. If the
placeholders in `AGENTS.md` are unresolved, derive and record the real commands
before continuing. Do not assume Node or invent `npm` commands.

Run coverage only when the project defines a coverage command or threshold.

## Rules

- Prefer to observe a test fail before implementing the corresponding behavior.
- If a useful automated failing test is impractical, explain why and agree on
  another verification method rather than adding a low-value test.
- Start from observable behavior, not helper internals.
- Keep high-level tests focused on critical contracts; test edge logic at lower
  levels where that gives clearer failures.
- Do not skip the required final gate listed in `AGENTS.md`.
