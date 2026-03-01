---
description: Summarize recent git changes and project state
allowed-tools: Bash(git log:*), Bash(git diff:*), Bash(git status:*), Bash(git branch:*)
---

# Catchup

Summarize what has happened in this project recently.

## Context
- Recent commits: !`git log --oneline -20`
- Current branch: !`git branch --show-current`
- Working tree status: !`git status`
- Uncommitted changes: !`git diff --stat HEAD`

## Output
1. **Recent activity**: Summarize the last 20 commits grouped by feature/area
2. **Current state**: What branch we're on, any uncommitted work
3. **Open threads**: Any TODO/FIXME/HACK comments added recently
4. Keep it concise — bullet points, not paragraphs
