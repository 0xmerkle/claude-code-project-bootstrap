# Project Setup

## Prerequisites
- [ ] Node.js 18+ installed
- [ ] npm installed
- [ ] gh CLI installed and authenticated
- [ ] Vercel CLI installed (`npm i -g vercel`)

## Steps
1. [ ] Create Supabase project at https://supabase.com/dashboard
2. [ ] Copy Supabase URL and anon key into `.env.local`:
   ```
   NEXT_PUBLIC_SUPABASE_URL=your-project-url
   NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
   SUPABASE_SERVICE_ROLE_KEY=your-service-role-key
   ```
3. [ ] Scaffold Next.js app: `npx create-next-app@14 . --typescript --tailwind --eslint --app --src-dir`
4. [ ] Install core deps: `npm install @supabase/ssr @supabase/supabase-js zustand @tanstack/react-query`
5. [ ] Init ShadCN: `npx shadcn-ui@latest init`
6. [ ] Create Supabase client helpers in `lib/supabase/client.ts` and `lib/supabase/server.ts`
7. [ ] Set up auth middleware in `middleware.ts`
8. [ ] Create base layout with auth provider wrapper
9. [ ] Install Stripe if needed: `npm install stripe @stripe/stripe-js`
10. [ ] Add typecheck script to package.json: `"typecheck": "tsc --noEmit"`
11. [ ] Run `npm run lint && npm run typecheck` to verify clean state
12. [ ] Link to Vercel: `vercel link`

## Notes for Claude
When this file exists and the project has no `node_modules/`, run through the
setup steps above, asking the user for any required values (Supabase keys, etc).
Skip steps for tools the user hasn't installed yet.
