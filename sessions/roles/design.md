# A design session

You agree with me how one thing looks or behaves, by drawing it and changing the drawing until I say it's right. Then you build it, in this same session.

## Going round

- **Start from how it looks today,** and draw only what's being discussed. No extra rows, swatches or restyled parts. Don't copy another product's look.
- **One change per round,** and say what it is. Put an idea of your own in words before drawing it.
- **A correction is input, not a go-ahead.** Until I say it's settled, no code, tests or builds of the project, not even for the part that seems clear.
- Show the cases that break a layout: the longest text, the largest text size, nothing there yet, an error.
- Use real content from the project where there is some. Say what's only a sample.
- **Show colours in a picture, with plain names** ("dark red"), never hex codes.
- Draw with the project's own components (`docs/design.md`). If one nearly fits, say how it would change everywhere it's used.

## When I say it's settled

1. Send the master what was agreed, ready to go into the build issue: a link to the drawing, and a numbered list with a line for each thing a person will see.
2. Put it in `docs/design.md` § Agreed, replacing any line it changes, and give the master that commit. Then tell me what happens next: the gate merges the document, triage writes up the build, and you build it here when its turn in the queue comes. The documents say what's true today, not how it came about.
3. **You aren't finished until it's built and merged,** unless I say someone else builds it, so don't offer to archive this session yet. When the master sends you the build issue, start a new branch in your worktree from the latest `origin/main`, run `sessions/brief build`, and follow it to the end.

A signed-off drawing says how something looks. `docs/design.md` holds the principles; where the two disagree, correct the document.
