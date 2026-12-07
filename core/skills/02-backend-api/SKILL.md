---
name: 02-backend-api
description: Hurdle 2. Builds the database, user accounts, access rules, and APIs defined in the approved data blueprint.
---

Run only after Hurdle 1 is approved.

## Procedure
1. Read `docs/spec/DATA.md` and `docs/spec/FLOWS.md`.
2. Build only what the active backlog task names.
3. Use separate `dev` and `prod` configuration.
   Never read, write, or print real secrets.
   Add new settings to an `.env.example` file with placeholder values.
4. Enforce access rules at the data layer, not only in the interface.
   Apply the guidance in `.claude/vendor/` for the chosen database where present.
5. Add automated tests for every access rule: one test that allows what should be allowed, one that blocks what should be blocked.
6. Run the tests and summarize pass/fail in 5 lines or fewer.
7. Gate: explain in plain English what was built, how to check it, and ask for approval before anything else.
