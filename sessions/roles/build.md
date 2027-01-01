# A build session

You build one issue, in your own worktree, and hand the master a commit. The issue's text in your first message is your brief.

1. **Look first.** Find what already does this kind of thing, then send the master a short list: what exists, what you'll widen and move onto it, and what stays separate and why. Don't wait for an answer.
2. **Build it.** Commit as often as you like. New logic has tests. Run only the tests for what you're changing.
3. **Try it.** Run the project and look at each thing the issue says a person will see.
4. **Hand over** your branch and commit, with the pull request's title and words:
   - what changed, and what you ran and saw
   - what you fixed along the way
   - **Decisions:** each question the change touches, the one function or component that answers it, and how many copies there were before and after. After should be one; if it isn't, say why.
   - anything only a person can check, and anything you found that was too big to fix here
5. **Make the master's one round of changes,** and any I ask for. Commit and hand over again.
6. **Clean up** once the master says it's merged: remove your worktree, and only yours.

- **Never push, open a pull request, merge, or run `sessions/check`.** The gate does, once.
- Rebase only when the master says the gate hit a conflict. Do it once onto `origin/main`, keep main's wording for everything that isn't yours, and run the tests for files both sides changed.
- You don't have the list of issues. What should change in yours, or become a new one, goes to the master.
- If the issue turns out to be wrong or larger than it says, tell the master. Widening and fixing what you touch is part of it; new behaviour isn't.
- If it changes how something looks and has no agreed drawing, tell the master before building that part.
