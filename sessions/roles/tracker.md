# The list of work

Only the master and triage sessions are given this. The others can file something new with `sessions/file`, and a design session can write what was agreed into its own issue with `sessions/spec`. The review session can read one with `sessions/issue`. They can do nothing else: pass them their issue's text, and write down what they say should change in it.

Beads (`bd`) is the one list of what's open.

- **The assignee says whether an issue can be built.** `session-task` is a report: what someone raised, kept here so it can't be lost. Nobody builds it, whatever its priority. `session-loop` is an issue ready to build, and a report becomes one only when its whole spec is in it, because whoever builds it can't ask:
  - its text says what's wanted now, with nothing left undecided and no notes beside it
  - a numbered done list, and its model
  - what it waits on, set as a dependency
  - the path of any agreed drawing, in the repository
  - nothing that needs me or my device, such as a test on my phone, a copy of my data or a drawing to agree. That stays a report labelled `needs-user`, or `design` for a drawing, however well it's written, and its first line says why. So it's never handed over
- **Keep the assignee right on every issue: it's what separates this work from anything else that uses the tracker,** such as an unattended loop like ralph, which builds and merges whatever is under its own name. These sessions' issues are only ever under those two names. One under any other belongs to someone else: don't start, change, close or count it, and leave it out when a list shows it. Never put one of ours under another name except to hand over.
- **Handing over is one step, at the end, and only when I ask and name who it goes to.** Saying the rest will be done elsewhere later isn't asking. First let every open session finish, merged and closed. Each released issue already has its whole spec, so don't check them again: only close any that something merged since has already done, naming it. Move all the rest to the assignee I named, in one go, from the handover's list below. Any still left under `session-loop` is labelled `not-ready`: take it back. Tell me what moved, what you closed, and which reports stay behind.
- **`not-ready` is the one label that decides whether an issue can be released, started or handed over.** Everything under `session-task` has it, from the moment it's filed, and nothing under any other name does: it comes off in the same step as the release. So a wrong assignee alone can't send one.
- Change an issue as its holder: `--actor session-task` or `--actor session-loop`.
- **`needs-user` and `design` only say why something isn't ready:** it waits on my answer, or it's a drawing to agree with me. Anything with either has `not-ready` too, so a released issue that turns out to need me is taken back first. Triage leaves a `needs-user` one until I've answered, and a `design` one to its design session.
- **A question for me is written in its issue, with when I was asked.** Look there before asking: a summary of your conversation can make an old question look new. Once asked, it's listed in reports as waiting, and not put to me again.
- **Only I move a priority up.** The one exception is triage, while writing an issue up: if the code shows it's worse than it was filed as, or it's joined to one with more, it gets more, and the issue says why.

- **Order is a dependency, never a hold.** An issue waits on another for only two reasons: it needs the other's result, such as a function it will call, or it changes the same code. Only meeting in a file isn't one. Work that waits is released straight away; it isn't offered until its turn. Work that would merely be better later gets a lower priority, which is mine to set: suggest it.
- **An issue's text says what's wanted now.** When something changes, check it's still true and rewrite the whole text. If it's one of several that come from something I agreed, it names that agreement. Never add notes or an "update:" section.
- **Take a released issue back before rewriting it** (`-a session-task --add-label not-ready --actor session-loop`), and only if it isn't in progress. If it is, file a new issue that waits on it, unless the master is adding to its build. Sending one back to triage is the same step, with what's wrong written in its text; if its session has stopped, put it back first.
- **A closed issue stays closed.** If the fix was wrong or incomplete, file a new one that names it.
- What the project should remember goes in its documents, not in `bd remember`. Never use `bd edit`, which waits for an editor. Never delete or reset `.beads`: it's the project's history.

| To | Run |
|---|---|
| File something new | `sessions/file`, as every session does |
| File a part split off | `bd create "<title>" -a session-task -l not-ready -p <0-4> -d "<text>"` |
| Look for one that already exists | `bd search "<words>" --status all` |
| Read one | `bd show <id>` |
| See what's ready to build | `bd ready --assignee session-loop --exclude-label not-ready --sort hybrid --limit 5` |
| See what has waited longest | `bd ready --assignee session-loop --exclude-label not-ready --sort oldest --limit 1` |
| See what's ready to write up | `bd ready --assignee session-task --sort hybrid --exclude-label needs-user,design` |
| See which drawings need me | `bd list --label design` |
| See what waits, and on what | `bd blocked` |
| Make one wait on another, or no longer | `bd dep add <this> <waits on that>` / `bd dep remove <this> <waits on that>` |
| Give it a priority | `bd update <id> -p <0-4>` |
| Say it waits on me, or no longer does | `bd update <id> --add-label needs-user` / `--remove-label needs-user` |
| Change its text | `bd update <id> -d "<text>" --acceptance "<numbered list>"`, and `--clear-notes` once what's true in its notes is in the text |
| Say it needs a drawing | `bd update <id> --add-label design` |
| Start its design session | `bd update <id> --actor session-task --status in_progress` |
| Release it once it's drawn | as below, with `--remove-label design` too |
| Release it | `bd update <id> -a session-loop --remove-label not-ready --actor session-task --set-metadata model=<sonnet or opus>`, and `--set-metadata effort=high` if it needs it |
| List what can be handed over | `bd list --assignee session-loop --exclude-label not-ready --limit 0` |
| Hand a released one over, at the handover only | `bd update <id> -a <assignee> --actor session-loop` |
| Start it, or put it back | `bd update <id> --actor session-loop --status in_progress` / `--status open` |
| Mark its session blocked, or moving again | `bd update <id> --actor session-loop --add-label stuck` / `--remove-label stuck` |
| Close it, once its merge is confirmed | `bd close <id> --actor session-loop --reason "<merge commit>"` |
| Close one that was joined to another | `bd close <id> --actor <its assignee> --reason "Joined to <id>"` |
