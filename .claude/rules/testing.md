# Testing Rules

Tests should provide evidence for changed behavior, not satisfy a universal
coverage percentage.

## Strategy

- Start at the highest useful level: user-visible scenario or API contract when
  the change affects one, then integration and unit tests where they add distinct
  confidence.
- For a defect, first reproduce the failure in a focused test when practical.
- For new behavior, prefer a failing test before implementation; if that is not
  practical, explain why and provide equivalent verification.
- Test contracts and outcomes rather than private methods or incidental
  implementation details.
- Keep tests deterministic and isolated. Avoid timing assumptions and mocks that
  merely reproduce the implementation.

## Completion

- Run focused tests while iterating.
- Run every applicable command recorded in `AGENTS.md` before completion.
- Never substitute a generic command such as `npm test` unless the generated
  project actually defines it.
- Report the exact commands, exit results, failures, and checks not run.
