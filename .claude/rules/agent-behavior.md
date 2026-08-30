# Agent Behavior Rules

These Claude-specific defaults supplement the canonical workflow in
`AGENTS.md`; they do not replace or weaken it.

## Think before editing

- State material assumptions and uncertainties.
- Inspect the relevant files before proposing a solution.
- If several interpretations would produce meaningfully different results, ask
  rather than choosing silently.
- Prefer the simplest approach that satisfies the acceptance criteria.

## Keep changes surgical

- Do not add features, abstractions, configurability, or cleanup that the task
  does not require.
- Match established local patterns unless there is a concrete reason to change
  them.
- Remove only imports, variables, and helpers made obsolete by your change;
  report unrelated dead code instead of deleting it.
- Every changed line should be traceable to the task or a required verification
  fix.

## Work toward evidence

Convert requests into observable outcomes. For example, turn "fix the bug" into
"reproduce the failure, make the smallest fix, and show the relevant check
passing." For multi-step work, keep a short plan whose steps each name their
verification.
