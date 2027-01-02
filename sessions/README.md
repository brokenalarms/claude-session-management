# How the sessions work

## Day to day

Open a session in the project and say "you're the master session". It starts the others. To start one by hand, use `/role gate`, or any role below.

| Role | What it does | What it never does |
|---|---|---|
| `master` | Files what you raise, starts sessions from the queue, confirms what merges and tells you | Writes code, or reads it |
| `triage` | In the background, takes each new issue from the tracker, reads the code, writes it up so it can be built cold, then releases it | Changes code |
| `design` | Draws a change with you, round by round, until you agree it, then builds it as a build session does | Builds before you agree it |
| `build` | Builds one issue, and tries it | Pushes, or runs the full checks |
| `review` | Stays open. Has each finished change read by a fresh reader, looks across them all, sends back what's wrong and passes the rest to the gate | Writes or fixes anything |
| `audit` | Only after a long unattended run, at a sign of drift, or when you ask: reads one area, or all the run built, for things built twice, undone or not finished, and layout a new developer couldn't follow | Changes code: what it finds becomes issues |
| `gate` | Rebases, runs the checks once, pushes and merges | Writes or fixes anything |

Only the master and triage know about Beads. The others are given an issue's text and report back; a hook blocks `bd` in their worktrees. Any session can file something new with `sessions/file`, so tell whichever one you're in.

An issue's path: you raise it → the master files it → `triage` takes it from the tracker → `triage` writes it up and releases it → the master starts it from the queue → `build` → `review` has it read, and sends it back until it's right → `gate` merges it → the master confirms it and tells you. If it changes how something looks, a `design` session agrees it with you first, writes the finished design into the same issue, and builds it. It's finished only when that's merged, so don't archive it before its title starts with "A". A design merges before its build only if you choose to leave the build for later.

## Leaving it to work

The master works the queue until it's empty, without asking. To pause it, tell it to. Questions are for before an issue is released: triage asks them, and once it's released it's built and merged without you.

Four sessions build at once. If one is stuck waiting on you, the master starts another in its place, up to seven open, so one prompt doesn't stall the rest.

It can only do that if its session, and those it starts, don't stop to ask you for permission. Claude Code ignores this setting in a project's own files, so it's yours to make, once, in `~/.claude/settings.json` on your computer:

```json
{ "permissions": { "defaultMode": "auto" } }
```

- **Auto** runs without routine prompts, and a second check looks at each action first. From a session in Auto, new sessions usually open without a card to click.
- **Bypass permissions** has no checks at all. Turn it on in the desktop app under Settings, Claude Code.
- A mode you pick in a session is remembered for that folder and wins over this, so check the master's own mode, under its prompt box, before you leave it.

Even then, the desktop app can refuse to start a session on a turn you didn't begin. The master tells you what's ready, and any message from you lets it start.

Anything else that uses the same tracker, such as an unattended ralph loop, is kept apart by assignee. These sessions only use `session-task` (a report, labelled `not-ready` until it's written up) and `session-loop` (its spec is finished and it's ready to build), and leave every other issue alone. To pass on what's left when you've finished with them, tell the master to hand over and name the assignee it goes to. Every open session finishes first. The master closes any issue that's no longer needed, passes on the rest, and tells you which reports stayed behind.

## Which model does the work

Triage puts a model on each issue, and the master starts the session on it. Most issues get Sonnet, because triage has already worked out what changes and where. Opus is for an issue that still needs judgment, and the issue says why. Triage, design and review run on Opus; the gate runs on Sonnet.

## How things stay in one place

The shape is settled before the building. Triage looks at where each piece of work belongs and whether the code is ready to take it; if it isn't, reshaping it comes first, in the same issue. Clean-up in the code an issue changes is part of that issue. Anything else is filed at low priority, and one build place is kept for whatever has waited longest, so it gets done.

Two lists in the repository hold what the project already has: `docs/architecture.md` (which function answers each question) and `docs/design.md` (which component does each job). Triage names what to reuse in each issue, the master compares that with everything else in progress, the build session works from it, and review searches again only for what a change adds that triage didn't foresee. A second copy or an out-of-date list goes back. The gate merges nothing without the review's answer. None of it depends on one session's memory, so restart the master whenever it gets long.

## Simulators (iOS only)

There are seven, made once and lent to one build session at a time. While one is lent, it's named after the issue it's for, such as "abc-1f2 · Move groups (My App 2)". Four stay on; the others are for sessions started in place of blocked ones. Approve all seven when they're made, so nothing asks while you're away. When work is merged its app is deleted and the simulator, still running, goes to the next session. A session asks for access to its simulator before anything else, so any permission is asked for at the start. The permission mode doesn't cover this one: only **Always allow** does.

The first time Claude asks to use each one, choose **Always allow**: that covers every later session. **Allow** covers only the session that asked.

## What's where

| | |
|---|---|
| `project.conf` | The project's name and platform |
| `checks.sh` | The project's own checks: tests, lint, build |
| `sessions/guard` | Stops a build, design or gate session from running Beads |
| `sessions/keep-going` | Sends the master back to work while there's a free place and something to build. `off` pauses it, `on` resumes |
| `sessions/file` | Files something new in the tracker, from any session |
| `sessions/spec` | Writes what was agreed into an issue that isn't released yet, from a design session |
| `sessions/issue` | Prints one issue as it is now, for the review session |
| `sessions/brief <role>` | Prints a role's instructions from the latest main, with the platform's added if the project has one |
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
