# AI Workflow Rules

> Prompt: Write imperative rules for how AI agents should work in this repo: read order, scope control, implementation cycle, verification, git hygiene, and closeout.

## Start of session

1. Read `CLAUDE.md` or `AGENTS.md`.
2. Read all seven context files in order.
3. Read the active spec under `context/specs/`.
4. State the unit of work before editing.

## Scope control

- Work on one unit at a time.
- Do not implement adjacent features unless the active spec requires them.
- Ask before changing architecture, dependencies, auth, schema, deployment, or public API shape.

## Verification

Before closeout, run the relevant checks and record actual results in `progress-tracker.md`.

## Closeout

1. Update `context/progress-tracker.md`.
2. Update any context file whose facts or rules changed.
3. If an external service was added, changed, debugged, or re-verified, update `context/integrations.md`.
4. List verification commands and results.
5. List next steps.
