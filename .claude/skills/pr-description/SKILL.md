---
name: pr-description
description: Writes pull request descriptions. Use when creating a PR, writing a PR, or when the user asks to summarize changes for a pull request.
---

When writing a PR description:

1. Collect the changes by running the helper script in this skill's folder:
   `powershell -NoProfile -File .claude/skills/pr-description/scripts/collect-changes.ps1`
   It prints the base branch, commits, referenced issues, changed files (added / modified / deleted / renamed), a diff stat and any test files touched. Pass `-Base <branch>` to override the base.
   If the script fails, do the same by hand: find the base (`gh pr view --json baseRefName -q .baseRefName`, else `gh repo view --json defaultBranchRef -q .defaultBranchRef.name`, else `main`, else `master`), then run `git log <base>..HEAD` and `git diff --name-status <base>...HEAD`.
2. Run `git diff <base>...HEAD` to read the actual changes.
3. Write a description following this format:

## What
One sentence explaining what this PR does.

## Why
Brief context on why this change is needed. If commits reference issues (from "ISSUES REFERENCED"), add `Closes #N` for issues this PR fixes and `Related to #N` for others.

## Changes
- Bullet points of specific changes made
- Group related changes together
- Mention any files deleted or renamed

## Testing
- Only tests that were actually run or added in the diff (see "TEST FILES TOUCHED").
- If nothing was tested, write "Not tested". Never invent tests or results.

## Risks / notes
- Breaking changes, migrations, config or env changes, follow-ups. Write "None" if there are none.

4. Show the draft to the user and wait for approval before running `gh pr create` or `gh pr edit`.
5. After approval, save the text to a file and use `gh pr create --base <base> --body-file <file>` or `gh pr edit --body-file <file>`.

## Rules
- Describe only what is in the diff.
- Keep it concise; reviewers skim.
