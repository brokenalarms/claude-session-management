# iOS: your simulator

The master lent you a simulator; its id is in your first message. It's one of a few that every session shares in turn.

- **Get it ready first, if you haven't already:** ask for access to it, once, then run `sessions/platforms/ios/simulator start <id>` and say it's ready. I expect any permission to be asked for now, and none later.
- If access is refused, tell me straight away and carry on with what doesn't need it. Don't keep retrying, make another, or use one you weren't lent.
- `sessions/platforms/ios/simulator run <id>` builds the app, installs it and opens it.
- Never act on "booted", which means whichever simulator is running. Use your id.
- After a tap, look at the screen again before the next one: a sheet or an animation moves everything.
- If you change stored data, check it by updating over a build from before the change.
- **Never shut it down, delete it or rename it.** When your work is merged, tell the master you've finished with it, and whether you left anything outside the app, such as Apple Health data.

**iOS's own component first.** Before building a control, gesture or animation, try the iOS or SwiftUI one, and use it as it is. If it falls short, build one shared component on top of it, and say in the pull request what iOS's couldn't do.
