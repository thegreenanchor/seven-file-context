# Credit

Seven-File Context is based on JavaScript Master's Six-File Context Methodology from "From Idea to Product: The AI-Driven Developer's Playbook," developed alongside Ghost AI.

Original source: <https://youtube.com/@javascriptmastery>

## What comes from the original six-file methodology

The original system established the core pattern:

- keep a `context/` folder at the project root
- use fixed markdown files as durable agent context
- tell the agent to read them in order at the start of each session
- document project overview, architecture, code standards, AI workflow rules, UI context, and progress tracking
- decompose work into focused specs
- implement one unit at a time

## What this repo adds

This repo adds one file and a few related workflow rules:

- `context/integrations.md`
- explicit separation between codebase architecture and external-service surface area
- env-var-name-only documentation rules, with no secret values
- per-service failure modes and recovery steps
- per-service "last verified working" dates
- integration-aware unit specs and session closeout
- examples and templates for applying the pattern across agents such as Claude Code, Codex, Gemini, Cursor, and similar tools

The repo is named `seven-file-context` to describe the extension clearly. It is not an attempt to rename or claim ownership of JavaScript Master's original six-file system.
