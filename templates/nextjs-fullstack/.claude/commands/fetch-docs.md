---
description: Fetch and summarize docs for project dependencies
allowed-tools: Bash(cat:*), Bash(npm list:*), Bash(npx:*), WebFetch
argument-hint: Optional specific package name
---

# Fetch Docs

Fetch and summarize documentation for project dependencies.

## Process
1. If $ARGUMENTS is provided, fetch docs for that specific package
2. Otherwise, read package.json and identify key dependencies
3. For each dependency:
   - What the package does
   - Key APIs used in this project
   - Current version vs latest version
   - Breaking changes or deprecation notices
4. Summarize findings concisely
