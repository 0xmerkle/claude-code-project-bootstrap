# Apify Actor

## Project Type
TypeScript Apify Actor using Crawlee and the Apify SDK.

## Directory Conventions
- `src/main.ts` — Actor entry point
- `src/routes.ts` — Request handler routes
- `.actor/actor.json` — Actor configuration
- `INPUT_SCHEMA.json` — Input schema definition
- `storage/` — Local storage (gitignored)

## Key Patterns
- Initialize with `await Actor.init()`, clean up with `await Actor.exit()`
- Get input: `const input = await Actor.getInput()`
- Store results: `await Dataset.pushData(data)`
- Queue URLs: use `RequestQueue` for crawl management
- Use `CheerioCrawler` for HTML, `PlaywrightCrawler` for JS-rendered pages

## Configuration
- Actor config in `.actor/actor.json` — name, version, build tag
- Input schema in `INPUT_SCHEMA.json` — defines expected input fields with types and descriptions
- Environment variables via `Actor.getInput()`, not process.env

## Commands
- `apify run` — Run actor locally
- `apify push` — Deploy to Apify cloud
- `npm run lint` — ESLint
- `npm run typecheck` — `tsc --noEmit`
- `npm test` — Run tests

## Deployment
- Apify cloud via `apify push`
