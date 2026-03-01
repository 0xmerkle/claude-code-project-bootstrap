# API Microservice

## Project Type
TypeScript API microservice using Hono framework on Node.js or Bun.

## Directory Conventions
- `src/index.ts` — App entry point, Hono app setup
- `src/routes/` — Route handlers grouped by domain
- `src/middleware/` — Custom middleware (auth, logging, CORS)
- `src/lib/` — Utilities, database clients, helpers
- `src/types/` — Shared TypeScript interfaces

## Key Patterns
- Create app: `new Hono()` with typed routes
- Group routes: `app.route('/api/v1', apiRoutes)`
- Middleware: `app.use('*', cors())`, `app.use('/api/*', authMiddleware)`
- Error handling: `app.onError()` for global error handler
- Validation: use Hono's built-in validator or Zod

## Database
- Supabase client via `@supabase/supabase-js` when database is needed
- Never use NextAuth or Clerk for auth — Supabase Auth only

## Commands
- `npm run dev` — Start dev server (or `bun run dev`)
- `npm run build` — Compile TypeScript
- `npm run lint` — ESLint
- `npm run typecheck` — `tsc --noEmit`
- `npm test` — Run tests

## Deployment
- Railway — push to main triggers deploy
- Entry point configured in `Procfile` or Railway settings
