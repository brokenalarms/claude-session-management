# How the sessions work

## Start a project

1. Install [Beads](https://github.com/gastownhall/beads) (the `bd` command), which holds the list of work.
2. Make a repository from this one and clone it. To add the kit to a project you already have, copy the `sessions/` folder into it instead.
3. Run setup once, from the project's root:

   ```bash
   sessions/setup "My Project"
   ```

   For an iOS app, name the platform and the Xcode scheme:

   ```bash
   sessions/setup "My App" --platform ios --scheme MyApp
   ```

4. Fill in `CLAUDE.md` and `checks.sh`, then commit. Setup never overwrites a file of yours; it lists any it left alone and what to add to them.

## Day to day

Open a session in the project and say "you're the master session". It starts the others. To start one by hand, use `/role gate`, or any role below.

| Role | What it does | What it never does |
|---|---|---|
| `master` | Files what you raise, starts sessions from the queue, reads their work | Writes code |
| `triage` | Reads the code and writes each issue so it can be built cold, then releases it | Changes code |
| `design` | Draws a change with you, round by round, until you agree it | Builds it |
| `build` | Builds one issue, and tries it | Pushes, or runs the full checks |
| `review` | Looks for a second copy of something the project already does | Sees the master's opinion first |
| `gate` | Rebases, runs the checks once, pushes and merges | Writes or fixes anything |

Only the master and triage know about Beads. The others are given an issue's text and report back; a hook blocks `bd` in their worktrees.

An issue's path: you raise it → the master files it → (if it changes how something looks, `design` agrees it with you) → `triage` writes it up and releases it → `build` → the master and `review` read it → `gate` merges it.

## How things stay in one place

Two lists in the repository hold what the project already has: `docs/architecture.md` (which function answers each question) and `docs/design.md` (which component does each job). Triage names what to reuse in each issue, the master compares that with everything else in progress, and the reviewer sends back a second copy or an out-of-date list. None of it depends on one session's memory, so restart the master whenever it gets long.

## Simulators (iOS only)

There are four, made once and lent to one build session at a time. When work is merged its app is deleted and the simulator, still running, goes to the next session. A session asks for access to its simulator before anything else, so any permission is asked for at the start.

The first time Claude asks to use each one, choose **Always allow**: that covers every later session. **Allow** covers only the session that asked.

## What's where

| | |
|---|---|
| `project.conf` | The project's name and platform |
| `checks.sh` | The project's own checks: tests, lint, build |
| `sessions/guard` | Stops a build, design or gate session from running Beads |
| `sessions/brief <role>` | Prints a role's instructions, with the platform's added if the project has one |
| `sessions/check` | What the gate runs: `checks.sh`, unless only documents changed |
| `sessions/roles/` | The instructions themselves. `all.md` goes to every role |
| `sessions/platforms/<name>/` | What only that platform needs |

`project.conf`, `checks.sh`, `CLAUDE.md` and `docs/` belong to the project. To take a newer kit, replace the `sessions/` folder.

## Add a platform

Make `sessions/platforms/<name>/` with any of these. Each is optional except `checks.sh`.

- `all.md`, or a file named after a role: added after that role's own instructions.
- `checks.sh`: becomes the project's `checks.sh`.
- `conf`: added to `project.conf`. `@SCHEME@` becomes what `--scheme` gave.
- `gitignore`: added to `.gitignore`.
