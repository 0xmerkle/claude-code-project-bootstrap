---
description: Review code changes for quality, bugs, and security
allowed-tools: Bash(git diff:*), Bash(git log:*), Bash(git status:*)
---

# Code Review

Review all uncommitted changes (staged and unstaged).

## Context
- Current diff: !`git diff HEAD`
- Recent commits: !`git log --oneline -5`

## Checks
1. **Bugs**: Logic errors, off-by-one, null/undefined access, race conditions
2. **Security**: Exposed secrets, SQL injection, XSS, unvalidated input
3. **TypeScript**: No `any`, proper error handling, correct types
4. **Style**: Follows project CLAUDE.md conventions
5. **Performance**: Unnecessary re-renders, N+1 queries, missing indexes

Output a numbered list of issues with severity (critical/warning/info).
If no issues found, confirm the code looks good.
