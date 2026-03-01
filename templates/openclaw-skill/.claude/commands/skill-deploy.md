---
description: Deploy skill to Mac Mini via Tailscale
allowed-tools: Bash(cat:*), Bash(grep:*)
---

# Skill Deploy

Deploy this OpenClaw skill to the Mac Mini.

**Important: Never execute scp or ssh commands. Only output them for the user to run.**

## Steps
1. Read CLAUDE.md and extract the Tailscale address and SSH user from the "Mac Mini Config" section
2. If either value is still a placeholder (`YOUR_MAC_MINI_TAILSCALE_IP` or `YOUR_SSH_USERNAME`), stop immediately and tell the user:
   > Before deploying, fill in your Mac Mini details in CLAUDE.md under "Mac Mini Config":
   > - Tailscale address (e.g. 100.x.x.x)
   > - SSH user (e.g. mike)
3. Read and display the final SKILL.md content
4. Validate SKILL.md:
   - Has valid YAML frontmatter with `name` and `description`
   - Name is kebab-case (lowercase letters and hyphens only)
   - Description is one sentence with no trailing period
   - Instructions contain specific, executable steps
   - Ends with a status message back to the user
5. If validation fails, list issues and stop
6. Output the exact commands for the user to copy and run:
   ```
   scp -r ./<skill-name>/ <user>@<tailscale-ip>:~/.openclaw/skills/
   ssh <user>@<tailscale-ip> "ls ~/.openclaw/skills/<skill-name>/"
   ```
   Replace `<skill-name>`, `<user>`, and `<tailscale-ip>` with the actual values.
7. Do NOT execute these commands — the user will run them manually
