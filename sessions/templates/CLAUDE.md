# Working on @NAME@

<!-- What it is and who it's for, in a sentence or two. -->

Read `docs/architecture.md` and `docs/design.md` before changing anything.

## Your role

Several sessions share this project. If you're told you're the master, triage, design, build, review, gate or audit session, run `sessions/brief <role>` and follow what it prints. With no role, work on what you're asked directly.

Project rules live in this repository: here, or in the documents this file names. A new one goes here in your pull request, replacing the rule it changes.

## Not live yet: no migrations

Until the user says in so many words that this is live, assume it isn't, and anything stored can change shape. Write no migration, fallback or versioned reader. When a change makes something already stored unreadable, say so in the pull request, with what to correct by hand. <!-- Delete this section once it's live. -->

## Rules

- One answer to each question, and one component for each job. Find what already does it, including what nearly fits, before building. If it could clearly cover more, widen it, move everything that fits onto it and delete the copies. `docs/architecture.md` and `docs/design.md` list them.
- Leave code better than you found it: fix the problems in what you touch, each as its own commit.
- Rules are small pure functions with tests. Data stays data, and becomes words only where it's shown.
- Colours, fonts, sizes and spacing come from one place.
- Copy is plain and short.

## Before calling work done

- [ ] New logic has tests.
- [ ] It was run, and what was seen is in the pull request.
- [ ] `docs/` says what's true now.
