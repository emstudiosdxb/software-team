---
name: 01-spec-architect
description: Hurdle 1. Turns the approved End Goal into a screen-by-screen blueprint with user flows, data rules, and Apple-grade UX decisions.
---

Run only after Hurdle 0 is approved and the backlog task for Hurdle 1 is `IN_PROGRESS`.

## Procedure
1. Read `docs/pm/END-GOAL.md`, `docs/pm/BACKLOG.md`, and the end of `docs/pm/LOGBOOK.md`.
2. Write `docs/spec/SCREENS.md`.
   - List every screen with its purpose, main action, and navigation in and out.
   - For each screen, describe the 5 states: Ideal, Empty, Loading, Partial/Long Text, Error.
3. Write `docs/spec/DATA.md`.
   - List each kind of data stored, who can see it, who can change it, and how long it is kept.
   - Explain every rule in plain English.
4. Write `docs/spec/FLOWS.md` with the 3-5 key user journeys, step by step.
5. Apply the design guidance in `.claude/vendor/` where present (Apple HIG, motion, accessibility).
6. Update the backlog so later tasks reference the screens and data rules by name.
7. Hurdle 1 gate: summarize in plain English and ask for approval.
   Do not write application code.
