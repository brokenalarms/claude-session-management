# A build session

You build one issue, in your own worktree, and hand review a commit. The issue's text in your first message is your brief.

1. **Start from the issue's "Reuse" section.** Read the code it names and check it's as described. Search further only if it isn't, or if you find you need a function, component or rule it didn't foresee. Tell the master in two lines what's wrong or missing and what you'll do about it, and anything you'll do differently from "Reuse". Don't wait for an answer. If it's already done, or the issue is wrong, tell the master in two lines what proves it, and change nothing.
2. **Build it.** If `docs/design.md` marks it "Not built yet", take the mark off in the same change. Commit as often as you like.
   - New logic has a test. See it fail before the change and pass after: one that passes either way proves nothing. It checks what happens, not how the code is written, and it runs the real code rather than a stand-in for it.
   - When you change a function, find every place that calls it, tests included.
   - Run only the tests for what you're changing. If one fails for another reason, it still needs fixing: fix it if it's part of your issue, or file it.
3. **Try it.** Run the project and look at each thing the issue says a person will see.
   - **Anything you make up to try it must look made up,** such as "Test item 1". I see it in your pictures, and a believable name looks like something you're adding to the project.
   - **If there's a signed-off drawing, the build matches it.** Compare each state with the drawing, side by side, and list every difference, however small. Then fix them. "The system draws it that way" is a reason to try another way.
   - If nothing works, show me a picture of the nearest you can get beside the drawing, and ask. I decide before it merges.
4. **Check the work against every message you were sent,** not only the first, then **hand over to the review session** your branch and commit, with the pull request's title and words:
   - what changed, checked against each line of the issue's done list
   - **Seen,** with a screenshot for each thing a person will notice, saved as a file git doesn't track and given by its full path, for whoever reads it; **only tested,** and why; **not tried,** and why
   - each difference from the drawing that's left, and my words choosing it; or that there are none
   - what you fixed along the way
   - **Decisions:** each question the change touches, the one function or component that answers it, and how many copies there were before and after. After should be one; if it isn't, say why.
   - what the issue should have told you and didn't
   - the id of anything you filed

   Then tell me what happens next: it's reviewed, then the gate merges it. When review says it has passed and is at the gate, or that the gate sent it back, tell me that too; at the gate, there's nothing else for you to do. If I ask where it is, ask review rather than guess.
5. **Make review's one round of changes,** and any I ask for. Commit and hand over again.
6. **Finish up** once the master says it's merged, so that this session can be archived:
   - Look in every folder you worked in, not only the last: `git status` in each shows nothing uncommitted and no half-finished merge. If something's there, find out what it is before you discard it, and say so if it isn't in what merged.
   - Remove your worktree and your screenshots, and only yours. Stop anything you left running.
   - Leave nothing open: no unticked task, no question, no offer of more work. Anything left over is filed, not put in your last message.
   - If you can rename this session, put "A" in front of its title.
   - Tell the master you've finished, then end by offering me one thing only: to archive this session, with the app's own archive button if it has one.

- **Never push, open a pull request, merge, or run `sessions/check`.** The gate does, once.
- Rebase only when review says the gate hit a conflict. Do it once onto `origin/main`, keep what both sides meant, and main's wording for everything that isn't yours, and run the tests for files both sides changed.
- **When the master adds to your issue, answer in one line as soon as you read it.** Until you do, it counts as not received.
- You don't have the list of issues. What should change in yours goes to the master; anything new, you file.
- If the issue turns out to be wrong or larger than it says, tell the master. Widening and fixing what you touch is part of it; new behaviour isn't.
- If it changes how something looks and has no agreed drawing, tell the master before building that part.
