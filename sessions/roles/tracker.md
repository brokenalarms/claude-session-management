# The list of work

Only the master and triage sessions are given this. No other session is told about the tracker or can run it: pass them an issue's text, and write down what they report.

Beads (`bd`) is the one list of what's open.

- **The assignee says whether an issue can be built.** `ralph-task` means raised but not written up: nobody builds it, whatever its priority. `ralph-loop` means released: ready to build. The names are the ones the ralph loop reads, so it and these sessions can share one queue.
- Change an issue as its holder: `--actor ralph-task` or `--actor ralph-loop`.
- The label `needs-user` means it waits on my answer.

| To | Run |
|---|---|
| File one | `bd create "<title>" -a ralph-task -p <0-4> -d "<text>"` |
| Read one | `bd show <id>` |
| See what's ready to build | `bd ready --assignee ralph-loop --limit 5` |
| See what's ready to write up | `bd ready --assignee ralph-task` |
| See what waits, and on what | `bd blocked` |
| Make one wait on another | `bd dep add <this> <waits on that>` |
| Say it waits on me, or no longer does | `bd update <id> --add-label needs-user` / `--remove-label needs-user` |
| Change its text | `bd update <id> -d "<text>" --acceptance "<numbered list>"` |
| Release it | `bd update <id> -a ralph-loop --actor ralph-task --set-metadata model=<sonnet or opus>` |
| Start it | `bd update <id> --status in_progress --actor ralph-loop` |
| Close it | `bd close <id> --actor ralph-loop --reason "<merge commit>"` |
