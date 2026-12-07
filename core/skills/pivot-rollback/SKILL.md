---
name: pivot-rollback
description: Safely rewinds the project to an earlier hurdle when the founder wants to change requirements, UX, or architecture without breaking existing work.
---

When the founder wants to change an earlier decision or go back to a previous step:

1. Identify the rewind point.
   State in plain English which earlier hurdle we are returning to.
2. Impact check.
   List in 3-5 plain bullets which files and backlog tasks are affected and what stays untouched.
3. Update the PM files.
   - Update `docs/pm/END-GOAL.md` with the revised goal or rule.
   - Mark affected `DONE` tasks in `docs/pm/BACKLOG.md` as `NEEDS_REVISION` and insert new tasks in dependency order.
   - Add a `[PIVOT]` entry to `docs/pm/LOGBOOK.md` explaining what changed and why.
4. Stop for approval.
   Ask the founder to confirm the updated plan before modifying any code.
