---
name: 04-mobile-builder
description: Builds iOS and Android screens one backlog task at a time.
---

Run only for the single backlog task marked `IN_PROGRESS`.

## Procedure
1. Read the matching screen in `docs/spec/SCREENS.md` and the data rules in `docs/spec/DATA.md`.
2. Build only that task: the mobile screens and navigation it names, following Apple HIG and the 60fps budget.
3. Implement all 5 states: Ideal, Empty, Loading skeleton, Partial/Long Text, Error with retry.
4. Add or update automated tests, run them, and summarize pass/fail in 5 lines or fewer.
5. Update `docs/pm/BACKLOG.md` and append to `docs/pm/LOGBOOK.md`.
6. Open one small pull request.
7. Gate: explain in plain English what was built, give "How to Check This Yourself", then stop and ask for approval.
