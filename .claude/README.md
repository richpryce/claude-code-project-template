# .claude Directory

Claude Code configuration for this project.

## Structure

```
.claude/
├── commands/           # Slash commands (loaded on invocation)
│   ├── start-bead.md
│   ├── complete-bead.md
│   ├── checkpoint.md
│   ├── status.md
│   ├── plan.md
│   ├── tdd.md
│   ├── code-review.md
│   └── brain-dump.md
├── rules/              # Auto-loaded every interaction
│   ├── agent-behavior.md   # Think-before-editing and surgical changes
│   ├── coding-style.md     # Fallback style when the project has no convention
│   ├── security.md         # Security checklist
│   └── testing.md          # Evidence-led testing and verification
├── hooks.json          # Automated hooks (beads reminders, console.log checks)
└── README.md
```

## What's Auto-Loaded

- `CLAUDE.md` (project root) — imports the canonical `AGENTS.md`
- `openspec/CLAUDE.md` — imports the scoped `openspec/AGENTS.md` on demand
- `.claude/rules/*` — all rules loaded every interaction
- `.claude/commands/*` — loaded only when invoked via `/command-name`
- `.claude/hooks.json` — hooks run on matching tool calls

Keep universal workflow in `AGENTS.md`. Keep these Claude-specific supplements
terse, and move task procedures to commands or scoped guidance rather than
duplicating the canonical file.
