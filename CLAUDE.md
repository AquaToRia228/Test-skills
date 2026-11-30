# Project instructions (PROJECT level — shared with the team via git)

This is a small TypeScript order-management demo used to practice Claude Code configuration.

## Universal standards
- TypeScript strict mode; no `any`.
- Small functions, early returns.
- Never commit secrets; use environment variables.

## Imported standards (modular CLAUDE.md via @import)
@docs/standards/naming.md

## Where other conventions live
- Test conventions: `.claude/rules/testing.md` (auto-loads for `**/*.test.*` files)
- API conventions: `.claude/rules/api-conventions.md` and `src/api/CLAUDE.md`
