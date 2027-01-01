<!-- session-kit: sessions/setup replaces this file -->
# Working on the session kit

This repository is the kit itself, not a project made from it. Read `README.md` and `sessions/README.md` first.

- Each rule is written once. What every session follows is in `sessions/roles/all.md`; what one role follows is in that role's file. Change a rule by rewriting its line, not by adding another.
- Anything about one platform goes in `sessions/platforms/<platform>/` and nowhere else. `sessions/test` fails if a project without a platform is told about one.
- Nothing here names a real project.
- Scripts run on macOS's own bash (3.2) as well as Linux.
- Run `sessions/test` before calling a change done. It needs `git` and `bd`.
