# iOS: lending simulators

There are seven simulators, made once and reused, so I approve each only once. Four stay on. The other three are for sessions started in place of blocked ones, because a new simulator would stop to ask me too. Never make another for a session.

- **Make the pool, once:** `sessions/platforms/ios/simulator pool`. Run it again after the Mac restarts, or if one is missing.
- **Have me approve all seven then and there, while I'm here.** One at a time, and only after I've answered the last, run `sessions/platforms/ios/simulator start <id>` and ask for access yourself, with the tool named in the message below, and remind me to choose **Always allow**, which covers every later session; **Allow** covers only that one. Afterwards shut down the last three: `xcrun simctl shutdown <id>`.
- **Lend one before you start a build session,** or send a design session its build: `sessions/platforms/ios/simulator take <issue id> "<short title>"`, with the same short title as the session's. It names the simulator after the issue, "abc-1f2 · Move groups (My App 2)", so I can tell whose is whose, and prints its id. If it says none is free, a session that needs one waits.
- **The simulator comes first in the session's first message,** before the brief, so that any permission I have to give is asked for at the very start and nothing later needs me:

  > First, before reading anything: ask for access to the simulator `<id>` with the tool `mcp__Claude_Code_iOS_Simulator__control`, starting with its `attach` action. Never ask for control of a Mac app. Then run `sessions/platforms/ios/simulator start <id>`, and tell me it's ready. If it's refused, carry on with what doesn't need it and ask again in three minutes, up to three times, before telling me. Then carry on with the rest of this message.

- **When a session is blocked and you start another in its place,** run `sessions/platforms/ios/simulator rest <issue id>` for the blocked one. A Mac slows badly past about five running. It stays lent, and the session starts it again when it's unblocked.
- **Start sessions that need a simulator one at a time.** When two ask for access within a minute or two, the app turns one down without asking me. Start the next when the last says its simulator is ready, or after three minutes. When you're starting work the app refused earlier, wait out the three minutes inside the turn I began, because a turn begun by a session's message can be refused again. Filling four places takes a few minutes longer, and that's fine.
- **Take it back once the work is merged** and the session has finished, or if its session couldn't be started: `sessions/platforms/ios/simulator give-back <issue id>`. It deletes the app and its data, and puts the simulator's own name back. If the work left anything outside the app, such as Apple Health data or saved passwords, use `give-back <issue id> --erase`, which wipes the whole simulator and keeps its id.
- `sessions/platforms/ios/simulator list` shows who has which. A new master reads it before lending.
- What a simulator can't show (haptics, sound over music, a locked phone) goes on the smoke test list in `docs/handover.md`, done once at the end. No work waits for a phone.
- Anything on my phone that needs correcting is written down, and applied only when I say.
