# The list of work

Only the master and triage sessions are given this. The others can file something new with `sessions/file`, and a design session can write what was agreed into its build issue with `sessions/spec`. They can do nothing else: pass them their issue's text, and write down what they say should change in it.

Beads (`bd`) is the one list of what's open.

- **The assignee says whether an issue can be built.** `session-task` is a report: what someone raised, kept here so it can't be lost. Nobody builds it, whatever its priority. `session-loop` is an issue ready to build, and a report becomes one only when its whole spec is in it, because whoever builds it can't ask:
  - its text says what's wanted now, with nothing left undecided and no notes beside it
  - a numbered done list, and its model
  - what it waits on, set as a dependency
  - the branch, commit and path of any agreed drawing, and that the build takes that commit in first
  - nothing that needs me or my device, such as a test on my phone, a copy of my data or a drawing to agree. That stays a report labelled `needs-user`, or `design` for a drawing, however well it's written, and its first line says why. So it's never handed over
- **Keep the assignee right on every issue: it's what separates this work from anything else that uses the tracker,** such as an unattended loop like ralph, which builds and merges whatever is under its own name. These sessions' issues are only ever under those two names. One under any other belongs to someone else: don't start, change, close or count it, and leave it out when a list shows it. Never put one of ours under another name except to hand over.
- **Handing over is one step, at the end, and only when I ask and name who it goes to.** Saying the rest will be done elsewhere later isn't asking. First let every open session finish, merged and closed. Each released issue already has its whole spec, so don't check them again: only close any that something merged since has already done, naming it. Move all the rest to the assignee I named, in one go, from the handover's list below. Any still left under `session-loop` has one of the three labels: take it back. Tell me what moved, what you closed, and which reports stay behind.
- **Nothing labelled `needs-spec`, `needs-user` or `design` is released, started or handed over,** whatever its assignee, so a wrong assignee alone can't send one. `needs-spec` is on every report from the moment it's filed, and comes off in the same step as its release: it belongs only under `session-task`, because being under `session-loop` means the spec is finished.
- Change an issue as its holder: `--actor session-task` or `--actor session-loop`.
- The label `needs-user` means it waits on my answer, and `design` that it's a drawing to agree with me. Triage writes up a report only once neither is on it.
- **A question for me is written in its issue, with when I was asked.** Look there before asking: a summary of your conversation can make an old question look new. Once asked, it's listed in reports as waiting, and not put to me again.
- **Only I move a priority up.** The one exception is triage, while writing an issue up: if the code shows it's worse than it was filed as, or it's joined to one with more, it gets more, and the issue says why.

- **Order is a dependency, never a hold.** An issue waits on another for only two reasons: it needs the other's result, such as a drawing or a function it will call, or it changes the same code. Only meeting in a file isn't one. Work that waits is released straight away; it isn't offered until its turn. Work that would merely be better later gets a lower priority, which is mine to set: suggest it.
- **An issue's text says what's wanted now.** When something changes, check it's still true and rewrite the whole text. If it's one of several that come from something I agreed, it names that agreement. Never add notes or an "update:" section.
- **Take a released issue back before rewriting it** (`-a session-task --add-label needs-spec --actor session-loop`), and only if it isn't in progress. If it is, file a new issue that waits on it, unless the master is adding to its build. Sending one back to triage is the same step, with what's wrong written in its text; if its session has stopped, put it back first.
- **A closed issue stays closed.** If the fix was wrong or incomplete, file a new one that names it.
- What the project should remember goes in its documents, not in `bd remember`. Never use `bd edit`, which waits for an editor. Never delete or reset `.beads`: it's the project's history.

| To | Run |
|---|---|
| File something new | `sessions/file`, as every session does |
| File a part split off, or a drawing | `bd create "<title>" -a session-task -p <0-4> -d "<text>"`, with `-l needs-spec`, or `-l design` for a drawing |
| Look for one that already exists | `bd search "<words>" --status all` |
| Read one | `bd show <id>` |
| See what's ready to build | `bd ready --assignee session-loop --exclude-label needs-spec,needs-user,design --sort hybrid --limit 5` |
| See what has waited longest | `bd ready --assignee session-loop --exclude-label needs-spec,needs-user,design --sort oldest --limit 1` |
| See what's ready to write up | `bd ready --assignee session-task --sort hybrid --exclude-label needs-user,design` |
| See which drawings need me | `bd list --label design` |
| See what waits, and on what | `bd blocked` |
| Make one wait on another, or no longer | `bd dep add <this> <waits on that>` / `bd dep remove <this> <waits on that>` |
| Give it a priority | `bd update <id> -p <0-4>` |
| Say it waits on me, or no longer does | `bd update <id> --add-label needs-user` / `--remove-label needs-user` |
| Change its text | `bd update <id> -d "<text>" --acceptance "<numbered list>"`, and `--clear-notes` once what's true in its notes is in the text |
| Release it | `bd update <id> -a session-loop --remove-label needs-spec --actor session-task --set-metadata model=<sonnet or opus>`, and `--set-metadata effort=high` if it needs it |
| List what can be handed over | `bd list --assignee session-loop --exclude-label needs-spec,needs-user,design --limit 0` |
| Hand a released one over, at the handover only | `bd update <id> -a <assignee> --actor session-loop` |
| Start it, or put it back | `bd update <id> --actor session-loop --status in_progress` / `--status open` |
| Mark its session blocked, or moving again | `bd update <id> --actor session-loop --add-label stuck` / `--remove-label stuck` |
| Close it, once its merge is confirmed | `bd close <id> --actor session-loop --reason "<merge commit>"` |
| Close one that was joined to another | `bd close <id> --actor <its assignee> --reason "Joined to <id>"` |
