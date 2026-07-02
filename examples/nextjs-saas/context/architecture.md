# Architecture

## Stack

- Next.js app router
- TypeScript
- PostgreSQL via Supabase
- Supabase Auth
- Supabase Storage for uploaded assets
- Resend for transactional email
- PostHog for product analytics
- OpenAI API for checklist draft generation
- Vercel deployment

## System boundaries

- Browser renders dashboards and forms.
- Next.js server actions handle mutations.
- Supabase owns auth, database, and file storage.
- External APIs are wrapped in `src/server/integrations/*` modules.

## Invariants

1. Client components never import server-only integration modules.
2. All database writes go through `src/server/db`.
3. All external HTTP calls go through `src/server/integrations`.
4. Uploaded assets are scoped to a workspace ID.
5. AI-generated checklist items are saved as drafts until a human approves them.
