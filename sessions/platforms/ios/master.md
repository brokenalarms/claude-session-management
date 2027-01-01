# iOS: lending simulators

There are four simulators, made once and reused, so I approve each only once. Never make another for a session.

- **Make the pool, once:** `sessions/platforms/ios/simulator pool`. It makes them and starts them. They stay on between issues. Run it again after the Mac restarts, or if one is missing. The first time each is used, remind me to choose **Always allow**, which covers every later session; **Allow** covers only that one.
- **Lend one before you start a build session:** `sessions/platforms/ios/simulator take <issue id>`. It prints the simulator's id. If it says none is free, a session that needs one waits.
- **The simulator comes first in the session's first message,** before the brief, so that any permission I have to give is asked for at the very start and nothing later needs me:

  > First, before reading anything: ask for access to the simulator `<id>`, then run `sessions/platforms/ios/simulator start <id>`, and tell me it's ready. If access is refused, tell me now and carry on with what doesn't need it. Then run `sessions/brief build` and follow it.

- **Take it back once the work is merged** and the session has finished: `sessions/platforms/ios/simulator give-back <issue id>`. It deletes the app and its data, and leaves the simulator on. If the work left anything outside the app, such as Apple Health data or saved passwords, use `give-back <issue id> --erase`, which wipes the whole simulator and keeps its id.
- `sessions/platforms/ios/simulator list` shows who has which. A new master reads it before lending.
- What a simulator can't show (haptics, sound over music, a locked phone) goes on the smoke test list in `docs/handover.md`, done once at the end. No work waits for a phone.
- Anything on my phone that needs correcting is written down, and applied only when I say.
