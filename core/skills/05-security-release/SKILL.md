---
name: 05-security-release
description: Final hurdle. Runs a security audit, store-readiness checks, and a launch checklist before release.
---

Run only after all build hurdles are approved.

## Procedure
1. Security audit.
   - Check for committed secrets, over-broad access rules, unvalidated input, and outdated dependencies.
   - Apply the checklists in `.claude/vendor/` where present.
   - Report each finding in plain English with severity and a proposed fix.
2. Fix only findings the founder approves, one task per session.
3. Release readiness.
   - Privacy policy and data-deletion path exist.
   - Production configuration is separate from development and contains no test data.
   - Error monitoring and a rollback plan are in place.
   - For mobile, confirm store listing assets, permissions wording, and review guidelines.
4. Write the launch checklist to `docs/pm/LAUNCH.md` and log the result in `docs/pm/LOGBOOK.md`.
5. Gate: ask for explicit approval before anything is published.
