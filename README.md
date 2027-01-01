<!-- session-kit: sessions/setup replaces this file -->
# Session kit

A starting point for any project built by several Claude Code sessions at once: a master that plans and hands out work, a triage session that writes issues up, a design session that agrees drawings with you, sessions that build, and a gate that checks and merges.

It works for any kind of project. An iOS project also gets simulators and an Xcode build; no other project is told about them.

## Install once on your computer

The list of work is kept by [Beads](https://github.com/gastownhall/beads), a command called `bd` that runs on your computer. The gate opens pull requests with GitHub's `gh`.

1. Install [Homebrew](https://brew.sh), if `brew --version` doesn't print a version. When it finishes, run the lines it shows under "Next steps".

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

2. Install Beads and `gh`:

   ```bash
   brew install beads gh
   ```

3. Sign in to GitHub:

   ```bash
   gh auth login
   ```

4. Check that Beads works:

   ```bash
   bd version
   ```

For an iOS app you also need Xcode, and XcodeGen if the project has a `project.yml`:

```bash
brew install xcodegen
```

## Start a project

1. Choose **Use this template** on GitHub, then clone the new repository. To add the kit to a project you already have, copy the `sessions/` folder into it instead.
2. Run setup once, from the project's root. It sets up Beads for the project too, so don't run `bd init` yourself.

   ```bash
   sessions/setup "My Project"
   ```

   For an iOS app, name the platform and the Xcode scheme:

   ```bash
   sessions/setup "My App" --platform ios --scheme MyApp
   ```

3. Fill in `CLAUDE.md` and `checks.sh`, then commit. Setup never overwrites a file of yours; it lists any it left alone and what to add to them.
4. Open a session in the project and say "you're the master session".

How the sessions work together: [`sessions/README.md`](sessions/README.md).
