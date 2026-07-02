# Build Plan

| Unit | Name | Goal | Depends on | Status |
| --- | --- | --- | --- | --- |
| 01 | App shell and workspace list | Render authenticated dashboard shell with placeholder workspace cards | None | Planned |
| 02 | Database schema | Add workspace, client, onboarding, and checklist tables | 01 | Planned |
| 03 | Client invite flow | Invite a client through Resend and magic link auth | 02 | Planned |
| 04 | Onboarding form | Let clients submit onboarding answers and upload assets | 03 | Planned |
| 05 | Checklist draft generation | Generate draft checklist items from onboarding answers | 04 | Planned |
| 06 | Weekly status email | Send status summaries for active launches | 05 | Planned |
