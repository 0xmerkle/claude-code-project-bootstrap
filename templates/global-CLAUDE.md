# Global Coding Rules

## Stack Defaults
- Next.js 14 App Router, TypeScript strict, Tailwind CSS, ShadCN UI
- Zustand for client state, TanStack React Query for server state
- Supabase for auth and database — never use NextAuth or Clerk
- Railway for backend deployment, Vercel for frontend deployment
- Stripe for payments via official SDK
- Mobile-first: start with mobile layout, scale up with min-width breakpoints

## TypeScript Rules
- Never use `any`. Use `unknown` + type guards, generics, or explicit types
- Prefer `interface` for object shapes, `type` for unions/intersections
- Enable strict mode in all tsconfig.json files
- Use `as const` for literal types, avoid type assertions

## Code Style
- Prefer named exports over default exports
- Co-locate tests next to source files (file.test.ts alongside file.ts)
- Use typed error classes — never throw raw strings
- Use ShadCN components before building custom ones
- Use `cn()` utility from `lib/utils` for conditional class merging

## Workflow Rules
- After every code change: run `npm run lint` and `npm run typecheck` before stopping
- Commit messages: imperative mood, under 72 chars, body explains "why"
- Never commit .env files — use .env.example for placeholders
- Run the full test suite before pushing

## Security
- Never log secrets or tokens
- Validate all external input at system boundaries
- Use parameterized queries — never interpolate user input into SQL
- Store secrets in environment variables, never in code
