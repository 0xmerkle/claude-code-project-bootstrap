# OpenClaw Skill

## Mac Mini Config
Tailscale address: YOUR_MAC_MINI_TAILSCALE_IP
SSH user: YOUR_SSH_USERNAME
Skills path: ~/.openclaw/skills/

## Project Type
Markdown-only skill for Finn, an AI agent running on a Mac Mini via the OpenClaw framework.

## Rules
- A skill is a FOLDER containing a SKILL.md — that is the entire deliverable
- Never create package.json, node_modules, or any code files
- `name` must be kebab-case (lowercase letters and hyphens)
- `description` must be one sentence, no trailing period
- Metadata must be single-line JSON if used
- Instructions must be specific, executable steps — not vague guidance
- Every skill must end with a status message back to the user

## SKILL.md Format
```
---
name: my-skill-name
description: One sentence describing what this skill does
---

## Steps
1. [Concrete action]
2. [Concrete action]

## Completion
Reply with: "Done. [Summary]."
```

## Deployment
- Skills live at `~/.openclaw/skills/<skill-name>/` on the Mac Mini
- Deploy via `scp -r` over Tailscale
- OpenClaw picks up new skills automatically — no restart needed
- Use `/skill:deploy` to deploy, `/skill:test` to generate a test message
