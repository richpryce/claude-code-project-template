# Coding Style Rules

These defaults apply only when the repository has not established a more
specific convention through formatters, linters, generated code, or nearby
implementation.

- Match the language, framework, naming, import ordering, and error-handling
  patterns already used in the affected area.
- Prefer clear, direct code over speculative abstractions.
- Keep functions and files cohesive. Split them when distinct responsibilities
  emerge, not to satisfy an arbitrary line count.
- Use names that express intent; avoid unexplained magic values.
- Explain non-obvious reasons and constraints in comments, not mechanics already
  visible in the code.
- Do not leave commented-out code or temporary debugging output.
- Let project formatters and linters decide mechanical style.
