# 👨‍✈️ copilot

The power of GitHub Copilot coding agent directly to your terminal.

Also installs [Matt Pocock's skills](https://github.com/mattpocock/skills)
globally (`~/.agents/skills`). Update them with `npx skills update -g`.

Config, symlinked in `~/.copilot`:

* `settings.json`: sets Claude Opus 5.6 as the default model
* `copilot-instructions.md`: links to [Claude Code's `CLAUDE.md`](../320-claude/config/CLAUDE.md),
  to have the same global instructions in both
