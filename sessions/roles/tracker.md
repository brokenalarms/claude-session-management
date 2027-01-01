# The list of work

Only the master and triage sessions are given this. No other session is told about the tracker or can run it: pass them an issue's text, and write down what they report.

Beads (`bd`) is the one list of what's open.

- **The assignee says whether an issue can be built.** `ralph-task` means raised but not written up: nobody builds it, whatever its priority. `ralph-loop` means released: ready to build. The names are the ones the ralph loop reads, so it and these sessions can share one queue.
- Change an issue as its holder: `--actor ralph-task` or `--actor ralph-loop`.
- The label `needs-user` means it waits on my answer.

- **Order is a dependency, never a hold.** Work that must follow other work waits on it in the tracker and is released straight away; it isn't offered until its turn. Work that would merely be better later gets a lower priority, which is mine to set: suggest it.
- **An issue's text says what's wanted now.** When something changes, check it's still true and rewrite the whole text. Never add notes or an "update:" section.
- **Take a released issue back before rewriting it** (`-a ralph-task --actor ralph-loop`), and only if it isn't in progress. If it is, file a new issue that waits on it.
- **A closed issue stays closed.** If the fix was wrong or incomplete, file a new one that names it.
- What the project should remember goes in its documents, not in `bd remember`. Never use `bd edit`, which waits for an editor. Never delete or reset `.beads`: it's the project's history.

| To | Run |
|---|---|
| File one | `bd create "<title>" -a ralph-task -p <0-4> -d "<text>"` |
| Look for one that already exists | `bd search "<words>" --status all` |
| Read one | `bd show <id>` |
| See what's ready to build | `bd ready --assignee ralph-loop --sort hybrid --limit 5` |
| See what has waited longest | `bd ready --assignee ralph-loop --sort oldest --limit 1` |
| See what's ready to write up | `bd ready --assignee ralph-task --sort hybrid` |
| See what waits, and on what | `bd blocked` |
| Make one wait on another | `bd dep add <this> <waits on that>` |
| Say it waits on me, or no longer does | `bd update <id> --add-label needs-user` / `--remove-label needs-user` |
| Change its text | `bd update <id> -d "<text>" --acceptance "<numbered list>"` |
| Release it | `bd update <id> -a ralph-loop --actor ralph-task --set-metadata model=<sonnet or opus>`, and `--set-metadata effort=high` if it needs it |
| Start it | `bd update <id> --status in_progress --actor ralph-loop` |
| Mark its session blocked, or moving again | `bd update <id> --actor ralph-loop --add-label stuck` / `--remove-label stuck` |
| Close it | `bd close <id> --actor ralph-loop --reason "<merge commit>"` |
