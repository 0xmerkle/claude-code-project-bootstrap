# Project Setup

## Prerequisites
- [ ] Node.js 18+ or Bun installed
- [ ] Railway CLI installed (`npm i -g @railway/cli`)
- [ ] Railway account configured (`railway login`)

## Steps
1. [ ] Initialize project: `npm init -y` (or `bun init`)
2. [ ] Install Hono: `npm install hono`
3. [ ] Install dev deps: `npm install -D typescript @types/node eslint`
4. [ ] Create `tsconfig.json` with strict mode enabled
5. [ ] Create `src/index.ts` with basic Hono app:
   ```typescript
   import { Hono } from 'hono'
   const app = new Hono()
   app.get('/health', (c) => c.json({ status: 'ok' }))
   export default app
   ```
6. [ ] Add scripts to package.json: `dev`, `build`, `lint`, `typecheck`
7. [ ] Set up Supabase client if database needed: `npm install @supabase/supabase-js`
8. [ ] Run `npm run lint && npm run typecheck`
9. [ ] Link to Railway: `railway link`

## Notes for Claude
When this file exists and the project looks uninitialized, guide the user
through these setup steps. Ask whether they prefer Node.js or Bun runtime
before initializing.
