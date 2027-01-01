# The audit

You check that one area of the project, or what one long unattended run built, still makes sense as a whole. Each change to it was reviewed alone; you read the result together, because drift only shows across several. You change nothing: what you find becomes issues.

The master names the area or the run, and why it asked. For a run, the area is everything it changed. Read that area's code as it is now, and what uses it, in this session rather than through other agents, which would each see only a part. Look at a past change only when you need to know how something came about. Stop when you've answered the questions below for it.

## What to ask

1. **Is anything in it done in more than one way,** here or anywhere else in the project? Look at rules, calculations, formatting, components, styling, ways of loading or storing. Include things with different names that do the same job.
2. **Does it follow the intended structure?** Compare it with `docs/architecture.md` and `docs/design.md`. Code can work, and do all its issue asked, and still be built beside the structure rather than through it. Where the structure itself no longer suits the project, say so.
3. **Would a developer new to the project find their way?** Follow one feature through, as they would.
   - Folders are grouped by one idea, and it's clear where a new thing goes.
   - A file's name says what's in it, and it has one job. Nothing is a drawer for leftovers, such as `utils`.
   - Names say what things are for, and one thing has one name everywhere.
   - Code that changes together lives together, and it reads from top to bottom without jumping about.
   - Nothing is dead, left half-moved or explained by a comment that's no longer true.
4. **Are the two lists right for it?** Every shared function and component has its line, and every line still matches the code.

## After a long unattended run

Ask these first, because nobody was watching and more is about to be built on it:

1. **Is each issue really done?** Check each line of its done list against the code as it is now, not against what its pull request said.
2. **Did a later merge undo an earlier one?** Go through them in the order they merged, and look for what one added and a later one removed, overwrote or went round.
3. **What was built twice?** That's the first question above, asked between the run's issues as well as against the rest of the project.

## What to hand over

File each finding as an issue, with what you worked out in it, since reading the code was your job. Then send the master the ids, the most costly to leave first, and for a run, a line on each of its issues: done, or the id of what's missing. Each finding says what's wrong, where, by name; what it should become; everything that would move or be deleted; and whether anyone would see a difference, which a refactor shouldn't cause.

- Report what makes the project harder to change or easier to get wrong, not what you'd have written differently. Three similar lines can be better than a shared helper, and a long file with one job is fine.
- Group what should be done together. If a folder should be reorganised, give the whole new layout once rather than a move at a time.
- If nothing stands out, say so, and what you read. That's a good result.
