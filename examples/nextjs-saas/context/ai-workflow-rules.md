# AI Workflow Rules

## Start of session

1. Read `CLAUDE.md` or `AGENTS.md`.
2. Read all files under `context/` in order.
3. Read the active spec.
4. Summarize the exact unit you are implementing.

## Scope control

- Implement one spec at a time.
- Do not add payments, chat, custom domains, or mobile-app work unless a spec explicitly says so.
- Ask before changing database schema, auth flow, env vars, or provider choices.

## Verification

Run relevant checks before closeout: `npm run typecheck`, `npm run lint`, `npm test`, and `npm run build`.
