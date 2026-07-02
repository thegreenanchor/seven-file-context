# Seven-File Context Methodology

A spec-driven, context-first methodology for building software with AI coding agents.

You are the architect. The agent is the implementation engine. Bring the thinking up front, document the system, then let the agent execute inside clear boundaries.

The first six files describe the codebase. The seventh file, `integrations.md`, describes the surface area outside the codebase: every external service the project depends on, with auth, env, endpoints, quotas, webhooks, recovery steps, and last-verified dates.

## The system

Put one folder, `context/`, at the project root. Put seven files inside it. Put `CLAUDE.md` and/or `AGENTS.md` at the root to tell agents to read the files in order.

```text
project-root/
├── CLAUDE.md
├── AGENTS.md
└── context/
    ├── project-overview.md
    ├── architecture.md
    ├── code-standards.md
    ├── ai-workflow-rules.md
    ├── ui-context.md
    ├── integrations.md
    └── progress-tracker.md
```

## Why context-first?

AI-assisted projects tend to fail in two ways:

1. **Vibe coding collapse** — the goal is vague, the agent guesses, and the codebase contradicts itself by week two.
2. **Feature drift** — you return after a gap and the agent has no durable memory of architectural decisions, scope boundaries, or current state.

A fixed set of files at a fixed path, read in a fixed order at the start of every session, reduces both failures.

## The files

### `project-overview.md`

Documents the product: what it is, who it serves, the core flows, success criteria, and what is explicitly out of scope.

### `architecture.md`

Documents the codebase: stack, boundaries, data model, API shape, deployment model, and invariants.

### `code-standards.md`

Documents conventions: file organization, naming, typing, error handling, state management, styling, tests, package management, and dependency rules.

### `ai-workflow-rules.md`

Documents how the agent should work: read order, scope boundaries, verification requirements, git hygiene, closeout rules, escalation rules, and what not to touch.

### `ui-context.md`

Documents the design system: tokens, colors, typography, spacing, components, interaction rules, accessibility, responsive behavior, and visual references. For non-UI projects, rename it to `interface-context.md`.

### `integrations.md`

Documents every external service the project talks to. Each service should include service name, purpose, auth method, env file path and var names, base URL and endpoint paths, quotas, webhooks, owner/account, failure modes and recovery steps, and last verified working date.

Start the file with a summary table so agents get the whole map quickly.

### `progress-tracker.md`

Documents live state: current phase, completed work, in-progress work, next work, blockers, decisions, and session notes.

## The before-you-build conversation

Before writing the context files, use an AI assistant to think through the project. Ask questions one at a time. Cover users, core flows, technical risks, data/storage, auth, external services, failure modes, technology decisions, success criteria, and out-of-scope boundaries.

## Spec-driven build

After the context files exist, decompose the project into focused units.

A unit should be one visible, verifiable result, inside one system boundary, small enough for one focused session, and backed by a verification checklist.

Save the full unit list at `context/specs/00-build-plan.md`. Each unit gets a spec at `context/specs/NN-feature-name.md`.

## Three-prompt implementation cycle

### Implement

```text
Read context/specs/NN-feature-name.md.
Update context/progress-tracker.md to mark this unit in progress.
Implement it exactly as specified.
Do not go beyond the scope of this unit.
```

### Correct

```text
The [specific element] does not match the spec.
Expected: [what the spec says].
Current: [what was built].
Fix only this. Do not change anything else.
```

### Close

```text
Implementation is complete and verified.
Mark unit NN complete in context/progress-tracker.md.
If any integration was added, modified, or re-verified, update context/integrations.md.
Commit the focused change.
```

## Session closeout standard

When a session changes project state:

1. Update `context/progress-tracker.md`.
2. Update any context file whose rules or facts changed.
3. If the session changed how the project talks to an external service, update `context/integrations.md` and bump the relevant "last verified working" date.
4. Record durable decisions somewhere outside the tracker if your team has a wiki or knowledge base.

## Credit

The original six-file system is JavaScript Master's. The seventh-file extension and integrations split are this repo's addition.
