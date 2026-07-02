# Agent Instructions

Acme Launchpad uses the Seven-File Context Methodology.

Before making changes, read these files in order:

1. `context/project-overview.md`
2. `context/architecture.md`
3. `context/code-standards.md`
4. `context/ai-workflow-rules.md`
5. `context/ui-context.md` or `context/interface-context.md`
6. `context/integrations.md`
7. `context/progress-tracker.md`

Then read the specific spec file for the unit you are implementing under `context/specs/`.

Rules:

- Work on one focused unit at a time.
- Do not expand scope beyond the active spec without asking.
- Do not put secrets in context files.
- If you add, change, or verify an external service, update `context/integrations.md`.
- At closeout, update `context/progress-tracker.md` with completed work, verification, decisions, blockers, and next steps.
