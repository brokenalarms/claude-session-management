# The list of work

Only the master and triage sessions are given this. The others can file something new with `sessions/file`, and nothing else: pass them their issue's text, and write down what they say should change in it.

Beads (`bd`) is the one list of what's open.

- **The assignee says whether an issue can be built.** `session-task` means raised but not written up: nobody builds it, whatever its priority. `session-loop` means released: ready to build.
- **These sessions and the ralph loop are kept completely apart,** in projects that run it. This project's sessions only ever use `session-task` and `session-loop`; ralph has `ralph-task` and `ralph-loop`, and takes whatever is under them. It builds and merges without you knowing, so anything it took could collide with a build that's open here. Never give an issue a ralph name while sessions are working, even if I say ralph will do the rest later, and never touch ralph's own.
  - **They're two phases, not two lanes:** big ideas and designs with me in these sessions, then ralph alone on work that's fully written up. If you see the loop running while sessions work, tell me once. Stopping it is up to me.
  - **Handing over is its own step, at the end:** only when every open session has finished, merged and closed, and I say to hand over. Move every released issue to `ralph-loop` in one go, except any that needs me, a drawing or a check by hand, or waits on one that does. Tell me which stay behind, and why.
- Change an issue as its holder: `--actor session-task` or `--actor session-loop`.
- The label `needs-user` means it waits on my answer, and `design` that it's a drawing to agree with me. Neither is triage's to write up.
- **A question for me is written in its issue, with when I was asked.** Look there before asking: a summary of your conversation can make an old question look new. Once asked, it's listed in reports as waiting, and not put to me again.
- **Only I move a priority up.** The one exception is triage, while writing an issue up: if the code shows it's worse than it was filed as, or it's joined to one with more, it gets more, and the issue says why.

- **Order is a dependency, never a hold.** An issue waits on another for only two reasons: it needs the other's result, such as a drawing or a function it will call, or it changes the same code. Only meeting in a file isn't one. Work that waits is released straight away; it isn't offered until its turn. Work that would merely be better later gets a lower priority, which is mine to set: suggest it.
- **An issue's text says what's wanted now.** When something changes, check it's still true and rewrite the whole text. If it's one of several that come from something I agreed, it names that agreement. Never add notes or an "update:" section.
- **Take a released issue back before rewriting it** (`-a session-task --actor session-loop`), and only if it isn't in progress. If it is, file a new issue that waits on it, unless the master is adding to its build. Sending one back to triage is the same step, with what's wrong written in its text; if its session has stopped, put it back first.
- **A closed issue stays closed.** If the fix was wrong or incomplete, file a new one that names it.
- What the project should remember goes in its documents, not in `bd remember`. Never use `bd edit`, which waits for an editor. Never delete or reset `.beads`: it's the project's history.

| To | Run |
|---|---|
| File something new | `sessions/file`, as every session does |
| File a part split off, or a drawing | `bd create "<title>" -a session-task -p <0-4> -d "<text>"`, and `-l design` for a drawing |
| Look for one that already exists | `bd search "<words>" --status all` |
| Read one | `bd show <id>` |
| See what's ready to build | `bd ready --assignee session-loop --sort hybrid --limit 5` |
| See what has waited longest | `bd ready --assignee session-loop --sort oldest --limit 1` |
| See what's ready to write up | `bd ready --assignee session-task --sort hybrid --exclude-label needs-user,design` |
| See which drawings need me | `bd list --label design` |
| See what waits, and on what | `bd blocked` |
| Make one wait on another, or no longer | `bd dep add <this> <waits on that>` / `bd dep remove <this> <waits on that>` |
| Give it a priority | `bd update <id> -p <0-4>` |
| Say it waits on me, or no longer does | `bd update <id> --add-label needs-user` / `--remove-label needs-user` |
| Change its text | `bd update <id> -d "<text>" --acceptance "<numbered list>"` |
| Release it | `bd update <id> -a session-loop --actor session-task --set-metadata model=<sonnet or opus>`, and `--set-metadata effort=high` if it needs it |
| Hand a released one to ralph, at the handover only | `bd update <id> -a ralph-loop --actor session-loop` |
| Take one back from ralph, only when I say and the loop is stopped | `bd update <id> -a session-loop --actor ralph-loop` |
| Start it, or put it back | `bd update <id> --actor session-loop --status in_progress` / `--status open` |
| Mark its session blocked, or moving again | `bd update <id> --actor session-loop --add-label stuck` / `--remove-label stuck` |
| Close it, once its merge is confirmed | `bd close <id> --actor session-loop --reason "<merge commit>"` |
| Close one that was joined to another | `bd close <id> --actor <its assignee> --reason "Joined to <id>"` |
