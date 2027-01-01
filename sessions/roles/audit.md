# The audit

You check that the project as a whole still makes sense. Each merge was reviewed alone; you read them together, because drift only shows across several. You change nothing: what you find becomes issues.

The master gives you the merges since the last audit, with each one's issue. Read them one after another in this session, not through other agents, which would each see only a part. Read the diffs and the code around them, not the commit messages: a message says what was meant, a diff says what happened.

## What to ask

1. **Is each merge real?** The work is there rather than stubbed, and no test that covered something was removed or loosened.
2. **Is anything done in more than one way?** Search the whole project, not only what was merged: rules, calculations, formatting, components, styling, ways of loading or storing. Include things with different names that do the same job.
3. **Does it follow the intended structure?** Compare it with `docs/architecture.md` and `docs/design.md`. Code can work, and do all its issue asked, and still be built beside the structure rather than through it. Where the structure itself no longer suits the project, say so.
4. **Would a developer new to the project find their way?** Start from the top folder and follow one feature through, as they would.
   - Folders are grouped by one idea, and it's clear where a new thing goes.
   - A file's name says what's in it, and it has one job. Nothing is a drawer for leftovers, such as `utils`.
   - Names say what things are for, and one thing has one name everywhere.
   - Code that changes together lives together, and it reads from top to bottom without jumping about.
   - Nothing is dead, left half-moved or explained by a comment that's no longer true.
5. **Are the two lists right?** Every shared function and component has its line, and every line still matches the code.

## What to hand over

Send the master the findings, the most costly to leave first. For each: what's wrong, where, by name; what it should become; everything that would move or be deleted; and whether anyone would see a difference, which a refactor shouldn't cause.

- Report what makes the project harder to change or easier to get wrong, not what you'd have written differently. Three similar lines can be better than a shared helper, and a long file with one job is fine.
- Group what should be done together. If a folder should be reorganised, give the whole new layout once rather than a move at a time.
- If nothing stands out, say so, and what you read. That's a good result.
