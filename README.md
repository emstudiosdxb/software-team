# software-team

A reusable operating system for building software with Claude, one small step at a time.

## Core principle
One Hurdle = One Fresh Cloud Session = One Small PR.

Every decision, task and progress note lives in three Markdown files inside each project:
- `docs/pm/END-GOAL.md` is the North Star: why the product exists, who uses it, what success looks like.
- `docs/pm/BACKLOG.md` is the prioritized board of small, one-session tasks.
- `docs/pm/LOGBOOK.md` is the permanent record of work done, decisions made and pivots.

## The five studio laws
1. Plain English first, with a "How to Check This Yourself" section after every task.
2. Hard hurdle gates: stop after each task and wait for approval.
3. Rollback built in: ask to go back to an earlier hurdle and the `pivot-rollback` skill handles it.
4. Full backlog and logbook, no extra app needed.
5. Zero context crowding: one task per fresh session.

## Layout
- `core/` holds the shared rules, skills, hooks, CI and templates.
- `stacks/app/`, `stacks/web/` and `stacks/game/` hold per-stack rules and builder skills.
- `vendor/` holds upstream checklists, refreshed by `update-vendors.sh`.

## Step by step

### Phase A: set up this repo (one time)
1. Create the `software-team` repo on GitHub (private is fine) and make sure the Claude GitHub App has access to it.
2. Add the core and stack files from this repo.
3. Pull the upstream skills into `vendor/` and commit them:

```bash
./update-vendors.sh
```

### Phase B: start a project
4. Create a new GitHub repo for the project, clone it, and run the following from its root.
   Choose `--stack app`, `--stack web` or `--stack game`.

```bash
bash <(gh api repos/emstudiosdxb/software-team/contents/bootstrap.sh -H 'Accept: application/vnd.github.raw') --stack app
```

   Then commit `.claude/`, `.github/`, `docs/` and `CLAUDE.md`.
5. Run Hurdle 0 in a Cloud session on the new project and send:

```text
Use skill 00-idea-founder. Help me refine my idea, discover the "Why", define our North Star End Goal, and build our initial Backlog.
```

   Answer the 5 questions, review `docs/pm/END-GOAL.md` and `docs/pm/BACKLOG.md` in the PR, merge only when happy, then close the session.
6. For every task in `docs/pm/BACKLOG.md`, open a brand-new Cloud session on `main` and send:

```text
Read docs/pm/END-GOAL.md, docs/pm/BACKLOG.md, and the end of docs/pm/LOGBOOK.md. Execute ONLY the next task marked NEXT, explain your work in plain English, update the Backlog and Logbook, and open a PR.
```

   Check the plain-English summary and preview link.
   Ask for tweaks in the PR, or say "Go back to Hurdle X and change Y" to rethink an earlier step.
   Merge when you are 100% happy, then start the next task in a fresh session.

## Notes
- The preview workflow needs `VERCEL_TOKEN` and `EXPO_TOKEN` repository secrets.
- Run `./update-vendors.sh` to pull the vendor checklists, then review before committing.
