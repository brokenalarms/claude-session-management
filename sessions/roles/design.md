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

1. Put what was agreed in `docs/design.md` § Agreed, replacing any line it changes. Commit that and the drawing on your branch. Then tell me what happens next: you write what we agreed into your issue, and go straight on to build it here, so the drawing and the code merge together. The documents say what's true today, not how it came about.
2. **Write the whole spec into your issue yourself,** so that anyone could build it from there with no more questions: `sessions/spec <your issue's id> <file with its whole text> <file with its done list>`. Start from the text in your first message and keep my words in it. Add the decisions and the drawing's path. Read the code it touches, and name under "Reuse" what to use or widen. The numbered done list has a line for each thing a person will see. It replaces what was there, so leave nothing out and nothing undecided. Ask me now about anything still open. Then give the master the id.
3. **Build it, in this same session and on the same branch.** You have the context, and a drawing on its own isn't the work. When the master says your issue is released, run `sessions/brief build` and follow it to the end. If we agreed more than one change can hold, build the rest here too, one after another.

**Only if I choose to leave the build for later,** mark the design's lines in `docs/design.md` "Not built yet" with your issue's id, and give the master the commit, so the gate merges it straight away and it doesn't wait on a branch.

A signed-off drawing says how something looks. `docs/design.md` holds the principles; where the two disagree, correct the document.
