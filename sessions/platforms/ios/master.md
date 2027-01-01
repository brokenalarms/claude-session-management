# iOS: lending simulators

There are seven simulators, made once and reused, so I approve each only once. Four stay on. The other three are for sessions started in place of blocked ones, because a new simulator would stop to ask me too. Never make another for a session.

- **Make the pool, once:** `sessions/platforms/ios/simulator pool`. Run it again after the Mac restarts, or if one is missing.
- **Have me approve all seven then and there, while I'm here.** For each in turn, run `sessions/platforms/ios/simulator start <id>` and ask for access yourself, and remind me to choose **Always allow**, which covers every later session; **Allow** covers only that one. Afterwards shut down the last three: `xcrun simctl shutdown <id>`.
- **Lend one before you start a build session:** `sessions/platforms/ios/simulator take <issue id>`. It prints the simulator's id. If it says none is free, a session that needs one waits.
- **The simulator comes first in the session's first message,** before the brief, so that any permission I have to give is asked for at the very start and nothing later needs me:

  > First, before reading anything: ask for access to the simulator `<id>`, then run `sessions/platforms/ios/simulator start <id>`, and tell me it's ready. If access is refused, tell me now and carry on with what doesn't need it. Then carry on with the rest of this message.

- **When a session is blocked and you start another in its place,** run `sessions/platforms/ios/simulator rest <issue id>` for the blocked one. A Mac slows badly past about five running. It stays lent, and the session starts it again when it's unblocked.
- **Take it back once the work is merged** and the session has finished: `sessions/platforms/ios/simulator give-back <issue id>`. It deletes the app and its data. If the work left anything outside the app, such as Apple Health data or saved passwords, use `give-back <issue id> --erase`, which wipes the whole simulator and keeps its id.
- `sessions/platforms/ios/simulator list` shows who has which. A new master reads it before lending.
- What a simulator can't show (haptics, sound over music, a locked phone) goes on the smoke test list in `docs/handover.md`, done once at the end. No work waits for a phone.
- Anything on my phone that needs correcting is written down, and applied only when I say.
