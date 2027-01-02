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

1. Put what was agreed in `docs/design.md` § Agreed, replacing any line it changes. Commit that and the drawing, and give the master the commit. Then tell me what happens next: the gate merges the drawing, you write what we agreed into the build issue, and you go straight on to build it here. The documents say what's true today, not how it came about.
2. **Once it's merged, write the whole spec into the build issue yourself,** so that anyone could build it from there with no more questions: `sessions/spec <build issue id> <file with its whole text> <file with its done list>`. Start from the text in your first message and keep my words in it. Add the decisions, and the drawing's path and merge commit. Read the code it touches, and name under "Reuse" what to use or widen. The numbered done list has a line for each thing a person will see. It replaces what was there, so leave nothing out and nothing undecided. Ask me now about anything still open. Then give the master the id.
3. **You aren't finished until it's built and merged,** unless I say someone else builds it, so don't offer to archive this session yet. You already have the context, so you go on to build it: when the master says to, start a new branch in your worktree from the latest `origin/main`, run `sessions/brief build`, and follow it to the end.

A signed-off drawing says how something looks. `docs/design.md` holds the principles; where the two disagree, correct the document.
