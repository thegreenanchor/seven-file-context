# Seven-File Context

![Seven-File Context Banner](assets/seven-file-context-featured-2x.png)

<p align="center">
  <img src="https://img.shields.io/badge/Status-Stable-brightgreen.svg" alt="Status" />
  <a href="https://github.com/thegreenanchor/seven-file-context/blob/main/LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT" /></a>
  <img src="https://img.shields.io/badge/PRs-welcome-brightgreen.svg" alt="PRs Welcome" />
</p>

<p align="center"><b>A durable, context scaffolding framework for AI coding agents.</b></p>

<p align="center">
  <a href="#install">Install</a> | 
  <a href="#the-seven-files">The Seven Files</a> | 
  <a href="#why-a-seventh-file">Why a Seventh File?</a> | 
  <a href="#security-rule">Security Rules</a> | 
  <a href="https://github.com/thegreenanchor/seven-file-context/blob/main/METHODOLOGY.md">Methodology</a>
</p>

A drop-in context system for AI coding agents.

Based on JavaScript Mastery's Six-File Context Methodology, with one added file: `integrations.md`, a durable map of the external services, auth methods, env vars, endpoints, quotas, webhooks, and recovery steps your project depends on.

> The first six files describe the codebase. The seventh describes the world the codebase has to talk to.

## Install

From the root of a new or existing project:

```bash
npx degit thegreenanchor/seven-file-context/template .
```

Or use the scaffold script:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/thegreenanchor/seven-file-context/main/scripts/scaffold.sh)
```

This adds `CLAUDE.md`, `AGENTS.md`, and a `context/` folder with seven files plus spec templates.

## The seven files

| File | Job | Updates |
| --- | --- | --- |
| `project-overview.md` | What you are building, why, who it serves, and what is explicitly out of scope | Rarely |
| `architecture.md` | Stack, boundaries, data flow, deployment, and invariants the codebase must never violate | When architecture shifts |
| `code-standards.md` | Framework conventions, file organization, naming, typing, styling, testing, and dependency rules | When conventions change |
| `ai-workflow-rules.md` | Imperative rules for the agent: scoping, read order, verification, git hygiene, and closeout | Rarely |
| `ui-context.md` | Design tokens, typography, layout patterns, components, accessibility, and responsive behavior | When the design system evolves |
| `integrations.md` | External services: purpose, auth method, env vars, endpoints, quotas, webhooks, failures, recovery, and last-verified dates | When an integration changes, gets added, or breaks |
| `progress-tracker.md` | Current phase, completed/in-progress/next work, decisions, blockers, and session notes | Every focused work session |

For non-UI projects, rename `ui-context.md` to `interface-context.md` and document the user/API/CLI interface instead.

## Why a seventh file?

The original six files describe the product and the codebase. Real projects also depend on things outside the repo: OAuth apps, email providers, analytics, databases, queues, payment processors, webhooks, FTP hosts, LLM APIs, CMSes, and deployment platforms.

That information usually ends up scattered across env files, source code comments, dashboards, old tickets, and someone's head. When an AI coding agent needs to work with an external service, it rediscovers the same details every session, or hallucinates them.

`integrations.md` gives those details one safe, durable home.

## Security rule

`integrations.md` must never contain credential values. It may document service names, auth methods, env file paths, env var names, base URLs, endpoint paths, webhooks, quotas, account references, failure modes, recovery steps, and last-verified dates. It must not contain API keys, tokens, passwords, private keys, client secrets, signed URLs, or production secret values.

## What goes where?

| If it is... | It belongs in... |
| --- | --- |
| A library you import | `architecture.md` |
| A framework convention for using a library | `code-standards.md` |
| An external HTTP API, OAuth app, FTP host, webhook, SaaS account, queue, database service, or auth dependency | `integrations.md` |
| A credential value | The env file or secret manager referenced by `integrations.md`, never the context file itself |
| A current outage or incident | `progress-tracker.md`, with a pointer back to the service in `integrations.md` |

Mnemonic: `architecture.md` is what runs inside your process. `integrations.md` is what runs outside it.

## Workflow

1. Have the before-you-build conversation. Clarify product scope, users, flows, technical risks, storage, auth, external services, and what is out of scope.
2. Generate the seven context files with the prompts in [`prompts/`](prompts/).
3. Decompose the project into focused units in `context/specs/00-build-plan.md`.
4. Write one spec file per unit.
5. Ask your agent to implement one unit at a time.
6. At closeout, update `progress-tracker.md` and any context files that changed. If any integration changed or was re-verified, update `integrations.md` and bump its date.

## When this is overkill

Use fewer files if you are building a tiny throwaway script, isolated library, toy project with no external services, or one-session prototype.

Use all seven when the project has auth, APIs, webhooks, databases, analytics, deployment, payments, or any service outside the repo.

## Examples

- [`examples/nextjs-saas/`](examples/nextjs-saas/) is a realistic SaaS-style context set with auth, database, email, analytics, deployment, and LLM integrations.

## Credit

Full credit to JavaScript Mastery for the original Six-File Context Methodology from "From Idea to Product: The AI-Driven Developer's Playbook," developed alongside Ghost AI.

This repo preserves that system and adds one extension: `integrations.md`, plus small multi-agent workflow adjustments. See [`CREDIT.md`](CREDIT.md).

## License

MIT. See [`LICENSE`](LICENSE).
