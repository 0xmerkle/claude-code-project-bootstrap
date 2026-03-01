# Claude Code Project Templates

A bootstrap system for scaffolding new projects with opinionated [Claude Code](https://docs.anthropic.com/en/docs/claude-code) configurations. Each template ships with a tailored `CLAUDE.md`, slash commands, and a setup task so Claude knows exactly how to work in your project from the first prompt.

## Project Types

| Type | What it's for | Tech Stack | Deploys to |
|------|--------------|------------|------------|
| **nextjs-fullstack** | Full-stack web apps with auth, payments, and database | Next.js 14 App Router, TypeScript, Tailwind, ShadCN UI, Supabase, Stripe | Vercel |
| **api-microservice** | Lightweight backend services and APIs | Hono, TypeScript, Supabase | Railway |
| **apify-actor** | Web scrapers and data extraction pipelines | Crawlee, Apify SDK, TypeScript | Apify Cloud |
| **openclaw-skill** | Markdown-only skills for Finn (OpenClaw AI agent on Mac Mini) | Markdown (no code) | Mac Mini via Tailscale |

## Prerequisites

- [git](https://git-scm.com/)
- [GitHub CLI (`gh`)](https://cli.github.com/) — authenticated (`gh auth login`)
- [Node.js & npm](https://nodejs.org/) (18+)
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code)

## Installation

```bash
# Clone the repo
git clone git@github.com:<your-username>/templates.git ~/dev/templates

# Make the bootstrap script executable
chmod +x ~/dev/templates/bootstrap.sh

# Add an alias (add to ~/.zshrc or ~/.bashrc)
alias claude-code-scaffold="~/dev/templates/bootstrap.sh"
```

## Usage

```bash
claude-code-scaffold <type> <project-name>
```

**Examples:**

```bash
claude-code-scaffold nextjs-fullstack my-saas-app
claude-code-scaffold api-microservice billing-service
claude-code-scaffold apify-actor linkedin-scraper
claude-code-scaffold openclaw-skill daily-summary
```

The script will:

1. Validate the project type and name
2. Copy the template into a new directory
3. Initialize a git repo
4. Create a private GitHub repo via `gh`
5. Install npm dependencies (if applicable)
6. Make an initial commit and push
7. Open the project in Claude Code

## What Each Template Gives You

Every template includes:

- **`CLAUDE.md`** — Project-specific rules, conventions, and stack details that Claude follows automatically
- **`tasks/00-setup.md`** — A setup checklist Claude reads on first run to initialize the project correctly
- **`.claude/commands/`** — Slash commands (see below)

## Slash Commands

### Shared commands (nextjs-fullstack, api-microservice, apify-actor)

| Command | What it does |
|---------|-------------|
| `/catchup` | Summarize recent git activity, current branch, uncommitted work, and open TODOs |
| `/fetch-docs` | Fetch and summarize documentation for project dependencies |
| `/review` | Review code changes for bugs, security issues, style violations, and performance |
| `/ship` | Lint, typecheck, test, commit, and push — stops on any failure |
| `/spec` | Write or review a technical specification for a feature or component |

### OpenClaw-specific commands

| Command | What it does |
|---------|-------------|
| `/skill:deploy` | Validate `SKILL.md` and output scp/ssh commands to deploy to Mac Mini |
| `/skill:test` | Generate a realistic test message to trigger the skill via Signal |

## OpenClaw Skills

The `openclaw-skill` type is different from the others — it produces **no code**. The entire deliverable is a `SKILL.md` file that defines a skill for Finn, an AI agent running on a Mac Mini.

**SKILL.md format:**

```yaml
---
name: my-skill-name
description: One sentence describing what this skill does
---

## Steps
1. [Concrete, executable action]
2. [Concrete, executable action]

## Completion
Reply with: "Done. [Summary]."
```

**Deployment:**

1. Fill in the Tailscale address and SSH user in `CLAUDE.md`
2. Run `/skill:deploy` — it validates your `SKILL.md` and prints scp/ssh commands
3. Run the printed commands to copy the skill to `~/.openclaw/skills/<skill-name>/` on the Mac Mini
4. OpenClaw picks up the skill automatically (no restart needed)
5. Test with `/skill:test` to generate a sample Signal message

## Global Coding Standards

The file `global-CLAUDE.md` contains shared rules applied across all project types:

- TypeScript strict mode, no `any`, prefer `interface` for object shapes
- Named exports, co-located tests, typed error classes
- ShadCN components before custom ones, `cn()` for class merging
- Lint and typecheck before stopping, full test suite before pushing
- Never commit `.env` files, never log secrets, parameterized queries only

**To apply these globally**, copy the file to your Claude Code config:

```bash
cp ~/dev/templates/global-CLAUDE.md ~/.claude/CLAUDE.md
```

This ensures Claude follows these conventions in every project, not just ones created from these templates.
