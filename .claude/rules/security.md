# Security Rules

Security findings block completion until they are fixed or explicitly accepted
by an authorized owner.

- Never hardcode or commit credentials, tokens, private keys, real personal data,
  or populated environment files.
- Validate untrusted input at the system boundary and encode output for its
  destination.
- Use parameterized database queries; never interpolate untrusted values into
  SQL, shell commands, paths, or templates.
- Preserve authentication, authorization, CSRF, and rate-limit boundaries when
  changing protected or public endpoints.
- Keep secrets and personal data out of logs, errors, fixtures, screenshots, and
  examples.
- Treat dependency, workflow, deployment, and infrastructure changes as
  security-sensitive and inspect their resulting permissions.

If sensitive material is exposed, stop, avoid reproducing it in commits or
reports, remove it from the pending change, and tell the owner what must be
revoked or rotated. Do not claim rotation was performed unless it was verified.
