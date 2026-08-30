# Checkpoint

Create an explicit safety point for coherent, verified progress.

## Instructions

1. Show the current state:
   ```bash
   git status --short
   git diff --check
   git diff --stat
   ```

2. Summarize the behavior or state this checkpoint preserves.

3. Run the relevant focused checks recorded in `AGENTS.md`, stage only task-owned
   files, and create an atomic commit:
   ```bash
   git add [specific files]
   git commit -m "type(scope): description"
   ```

4. Run `bd sync` only when a Dolt remote is configured. Push only when the task
   or repository workflow requires publishing the branch.

5. Report the commit hash, included files, checks run, and any work still
   uncommitted.

## When to checkpoint

- after completing a coherent slice of behavior;
- before a risky change;
- at an explicit review or handoff boundary.

Do not create timer-driven or noisy checkpoints for incomplete edits.
