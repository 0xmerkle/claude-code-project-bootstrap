# Next.js Fullstack App

## Project Type
Next.js 14 App Router with TypeScript, Tailwind CSS, ShadCN UI, Supabase, and Stripe.

## Directory Conventions
- `app/` — Routes and layouts (App Router)
- `components/` — Reusable UI components (ShadCN + custom)
- `lib/` — Utilities, Supabase clients, helpers
- `lib/utils.ts` — `cn()` class merging utility
- `actions/` — Server actions
- `types/` — Shared TypeScript interfaces and types

## Supabase
- Use `@supabase/ssr` for server-side client creation
- Browser client: `createBrowserClient()` from `lib/supabase/client.ts`
- Server client: `createServerClient()` from `lib/supabase/server.ts`
- Auth: Supabase Auth with middleware-based session refresh in `middleware.ts`
- Never use NextAuth or Clerk

## Styling
- Tailwind CSS with ShadCN components — use ShadCN before building custom
- Mobile-first: start with mobile layout, use `sm:`, `md:`, `lg:` to scale up
- Use `cn()` for conditional class merging

## Payments
- Stripe via official `stripe` SDK (server) and `@stripe/stripe-js` (client)
- Webhook handler in `app/api/webhooks/stripe/route.ts`

## Environment Variables
- `.env.local` for local dev (never commit)
- Required: `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`
- Stripe: `STRIPE_SECRET_KEY`, `NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY`, `STRIPE_WEBHOOK_SECRET`

## Commands
- `npm run dev` — Start dev server
- `npm run build` — Production build
- `npm run lint` — ESLint
- `npm run typecheck` — `tsc --noEmit`

## Deployment
- Vercel — push to main triggers deploy
