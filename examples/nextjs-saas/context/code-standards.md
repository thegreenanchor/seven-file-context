# Code Standards

## File organization

- Put route files under `src/app`.
- Put reusable UI in `src/components`.
- Put server-only integration code in `src/server/integrations`.
- Put database access in `src/server/db`.

## Types and schemas

- Use TypeScript strict mode.
- Validate form input with Zod before writes.

## Error handling

- Return user-safe messages from server actions.
- Log provider-specific errors on the server only.
- Never expose API keys, tokens, or provider raw errors to the browser.

## Testing

- Unit test pure checklist logic.
- Integration test server actions that touch database state.
- Mock external providers in tests.
