---
description: Lint, typecheck, test, commit, and push
allowed-tools: Bash(npm run:*), Bash(npx:*), Bash(git add:*), Bash(git commit:*), Bash(git push:*), Bash(git status:*), Bash(git diff:*), Bash(git branch:*)
---

# Ship

Prepare and push code for deployment.

## Context
- Current status: !`git status`
- Current branch: !`git branch --show-current`

## Steps (stop on failure)
1. Run `npm run lint` — fix any lint errors before proceeding
2. Run `npm run typecheck` (or `npx tsc --noEmit`) — fix type errors before proceeding
3. Run `npm test` if tests exist — fix failures before proceeding
4. Show a summary of what will be committed
5. Stage all changes: `git add -A`
6. Create a commit with a descriptive message (imperative mood, under 72 chars)
7. Push to origin: `git push`
8. Report success with commit hash and branch name
