# Integrations

## Security rule

This file documents service maps only. It must never contain credential values.

## Summary

| Service | Purpose | Auth | Env vars | Last verified |
| --- | --- | --- | --- | --- |
| Supabase | Auth, Postgres, storage | URL + anon key + service role on server | `SUPABASE_URL`, `SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY` | 2026-07-02 |
| Resend | Transactional email | Bearer token | `RESEND_API_KEY`, `RESEND_FROM_EMAIL` | 2026-07-02 |
| PostHog | Product analytics | Project API key | `NEXT_PUBLIC_POSTHOG_KEY`, `NEXT_PUBLIC_POSTHOG_HOST` | 2026-07-02 |
| OpenAI | Draft checklist generation | Bearer token | `OPENAI_API_KEY` | 2026-07-02 |
| Vercel | Hosting and env management | Vercel project access | Vercel dashboard/env store | 2026-07-02 |

## Supabase

**Purpose in this project:** Auth, Postgres database, and client asset storage.

**Auth method:** Supabase URL and anon key in browser; service role key on server only.

**Env file / vars:** `.env.local` -> `SUPABASE_URL`, `SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`

**Operations used:** Auth sign-in/magic links, CRUD tables, storage upload/download.

**Failure modes + recovery:** If auth redirects fail, verify site URL and redirect URLs. If server writes fail, verify service role key is loaded only server-side.

**Last verified working:** 2026-07-02

## Resend

**Purpose in this project:** Client invites and weekly status summaries.

**Auth method:** Bearer token in env.

**Env file / vars:** `.env.local` -> `RESEND_API_KEY`, `RESEND_FROM_EMAIL`

**Operations used:** `POST /emails`

**Failure modes + recovery:** If email is rejected, verify sending domain DNS records. If API returns 401, rotate token and update deployment env.

**Last verified working:** 2026-07-02

## PostHog

**Purpose in this project:** Product analytics for onboarding completion and blocked launches.

**Auth method:** Project API key.

**Env file / vars:** `.env.local` -> `NEXT_PUBLIC_POSTHOG_KEY`, `NEXT_PUBLIC_POSTHOG_HOST`

**Events used:** `workspace_created`, `client_invited`, `onboarding_submitted`, `checklist_generated`, `launch_blocked`

**Last verified working:** 2026-07-02

## OpenAI

**Purpose in this project:** Generate draft launch checklist items from onboarding answers.

**Auth method:** Bearer token in server env.

**Env file / vars:** `.env.local` -> `OPENAI_API_KEY`

**Failure modes + recovery:** If rate limited, queue generation or retry with backoff. If output schema fails validation, regenerate and save no draft until valid.

**Last verified working:** 2026-07-02

## Vercel

**Purpose in this project:** Hosting, previews, production deploys, and production env vars.

**Auth method:** Vercel project/team access through dashboard or CLI.

**Env storage:** Vercel project environment variables.

**Failure modes + recovery:** If build fails in Vercel but works locally, compare Node version, env vars, and install command.

**Last verified working:** 2026-07-02
