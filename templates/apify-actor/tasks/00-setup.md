# Project Setup

## Prerequisites
- [ ] Node.js 18+ installed
- [ ] Apify CLI installed (`npm i -g apify-cli`)
- [ ] Apify account with API token configured (`apify login`)

## Steps
1. [ ] Initialize actor: `npx apify-cli create . --template typescript-crawlee` (or scaffold manually)
2. [ ] Verify `src/main.ts` entry point exists
3. [ ] Define input schema in `INPUT_SCHEMA.json`
4. [ ] Configure `.actor/actor.json` with name and description
5. [ ] Add typecheck script to package.json: `"typecheck": "tsc --noEmit"`
6. [ ] Run locally to verify: `apify run`
7. [ ] Run `npm run lint && npm run typecheck`

## Notes for Claude
When this file exists and the project looks uninitialized, guide the user
through these setup steps. Ask what the actor should scrape/process before
choosing a crawler type (Cheerio vs Playwright).
