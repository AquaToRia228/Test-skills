# CCA-F Domain 3 Lab — hands-on config practice

**Step 0:** in PowerShell run `.\setup.ps1` once. It renames `dot-claude` → `.claude` and `dot-mcp.json` → `.mcp.json`
(they were delivered under temporary names because those locations are write-protected for remote tools).
If scripts are blocked: `powershell -ExecutionPolicy Bypass -File .\setup.ps1`, or rename the two items manually.

Then open this folder in Claude Code (`cd cca-domain3-lab && claude`) and work through each point.
Every exam fact below maps to a real file in this project.

| # | Exam point | File(s) here | Try this |
|---|-----------|--------------|----------|
| 1 | CLAUDE.md hierarchy + `@import` + `/memory` | `CLAUDE.md`, `src/api/CLAUDE.md`, `docs/standards/naming.md`, `examples/user-CLAUDE.md.example` | Run `/memory` — see which files are loaded. Ask "what naming rules apply?" → answer comes from the @imported file. |
| 2 | Path-scoped rules | `.claude/rules/testing.md`, `.claude/rules/api-conventions.md` | Ask Claude to edit `src/components/Button.test.tsx` → testing rule loads. Edit `Button.tsx` → it doesn't. |
| 3 | Slash commands (team vs personal) | `.claude/commands/review.md` | Type `/review src/api/orders.ts`. Then copy it to `~/.claude/commands/my-review.md` → personal-only version. |
| 4 | Skills + frontmatter | `.claude/skills/analyze-codebase/SKILL.md` | Run `/analyze-codebase` with no args → `argument-hint` prompts you. Note output stays out of main chat (`context: fork`). |
| 5 | MCP scopes + env vars | `.mcp.json`, `examples/user-claude.json.example` | `set GITHUB_TOKEN=...` (Windows) then start Claude → `/mcp` lists the server. Add a personal one: `claude mcp add --scope user ...` |
| 6 | CI headless mode | `ci/review.sh`, `ci/review-schema.json` | Run the script → JSON findings, no interactive hang. |
| 7 | Sessions & context | (CLI) | See "Sessions cheat sheet" below. |
| 8 | API loop + tool_choice | `examples/agent_loop.py` | Read the comments; run with `ANTHROPIC_API_KEY` set. |

---

## 1. CLAUDE.md hierarchy (memorize the 3 levels)

| Level | Location | Shared via git? | Exam trap |
|-------|----------|-----------------|-----------|
| User | `~/.claude/CLAUDE.md` | **No** | New teammate doesn't get rules → they were put at user level |
| Project | `./CLAUDE.md` or `./.claude/CLAUDE.md` | Yes | Put team standards here |
| Directory | `src/api/CLAUDE.md` | Yes | Loaded when working in that directory; bad for files spread everywhere |

- `@docs/standards/naming.md` inside CLAUDE.md = import another file (keeps it modular).
- `/memory` = verify which memory files are loaded (diagnose "works for me, not for them").

## 2. Rules vs directory CLAUDE.md
- `.claude/rules/*.md` with frontmatter `paths: ["**/*.test.tsx"]` loads **only when editing matching files**.
- Choose rules (glob) when files are **spread across directories** (tests next to source).
- Choose directory CLAUDE.md when conventions match **one folder**.
- No `paths:` → rule always loads (a way to split a big CLAUDE.md into topics).

## 3–4. Commands vs Skills vs CLAUDE.md

| Need | Use |
|------|-----|
| Always-on universal standards | CLAUDE.md |
| Auto-applied by file type | `.claude/rules/` with `paths` |
| Team on-demand workflow | `.claude/commands/` or `.claude/skills/` (in git) |
| Personal workflow | `~/.claude/commands/` / `~/.claude/skills/` (use a **different name** so teammates aren't affected) |
| Verbose / exploratory skill | `context: fork` |
| Restrict what a skill can do | `allowed-tools` |
| Prompt for missing params | `argument-hint` |

## 5. MCP scopes

| File | Scope | Use for |
|------|-------|---------|
| `.mcp.json` (repo root) | Project — in git | Shared team servers; secrets via `${GITHUB_TOKEN}` |
| `~/.claude.json` | User — personal | Experimental/personal servers |

All configured servers' tools are discovered at connection time and available **simultaneously**.
Prefer community servers (Jira, GitHub) over custom ones; custom only for team-specific workflows.

## 6. CI flags
- `-p` / `--print` → non-interactive (fixes "job hangs waiting for input").
- `--output-format json` + `--json-schema` → machine-parseable findings for inline PR comments.
- Review with a **separate** instance, not the session that wrote the code.
- On re-runs, pass previous findings and ask for **new or unaddressed** issues only.

## 7. Sessions cheat sheet

| Command | What it does | When |
|---------|--------------|------|
| `claude --resume auth-investigation` | Continue a named session | Prior context still valid |
| `claude --resume <name> --fork-session` / SDK `fork_session` | Branch from shared baseline | Compare 2 approaches |
| New session + pasted summary | Fresh start | Prior tool results are stale |
| `/compact` | Shrink context | Long exploration filled context |
| Explore subagent | Isolate verbose discovery, return summary | Big multi-phase tasks |
| Plan mode (Shift+Tab) | Explore & design before edits | Multi-file / architectural changes |

When resuming after code changes: **tell the agent which files changed** for targeted re-analysis.

## 8. API loop

| `stop_reason` | Action |
|---------------|--------|
| `"tool_use"` | Run tools, append `tool_result`, call again |
| `"end_turn"` | Stop, return answer |

| `tool_choice` | Meaning |
|---------------|---------|
| `{"type":"auto"}` | May answer with text instead of a tool |
| `{"type":"any"}` | Must call *some* tool (good when doc type unknown) |
| `{"type":"tool","name":"extract_metadata"}` | Must call *this* tool (force first step) |

Anti-patterns: stopping on text content, parsing "DONE", iteration cap as main stop condition.
