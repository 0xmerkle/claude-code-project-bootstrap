# Skill Setup

## Prerequisites
- [ ] Mac Mini reachable over Tailscale (`ssh mac-mini` works)
- [ ] Understand what the skill should do

## Steps
1. [ ] Edit SKILL.md: set `name` to a kebab-case skill name
2. [ ] Edit SKILL.md: write a one-sentence `description` (no trailing period)
3. [ ] Write specific, executable instruction steps in the body
4. [ ] Ensure the skill ends with a status/completion message
5. [ ] Deploy with `/skill:deploy`
6. [ ] Test with `/skill:test`

## Notes for Claude
This is a markdown-only project. Never create package.json or any code files.
The entire deliverable is a folder containing SKILL.md. When this file exists
and SKILL.md still has placeholder content, guide the user through defining
what the skill should do.
