# agent-config

Personal instructions and skills for AI coding agents, written once and shared by every agent and project.

## Why this repo exists

I use Claude Code at home and GitHub Copilot (in Rider and WebStorm) at work. Both read the same kind of files —
global instructions and `SKILL.md` skills — but each looks for them in its own folder. This repo is the single
source of truth: install scripts symlink each file into every agent's folder, so an edit here reaches all agents
at once, in every project, with no copying.

## Layout

| Path                     | Purpose                                                          |
| ------------------------ | ---------------------------------------------------------------- |
| `instructions/global.md` | Global instructions, loaded in every session by every agent      |
| `skills/<name>/SKILL.md` | Skills, loaded on demand when a task matches their `description` |
| `install/claude.sh`      | Links everything into Claude Code                                |
| `install/copilot.sh`     | Links everything into GitHub Copilot for JetBrains IDEs          |
| `install/lib.sh`         | Shared link, backup and uninstall logic                          |
| `templates/<name>.md`    | Master copies of project-level rules; not installed (see below)  |

### Instructions vs skills

- **Instructions** (`global.md`) are standing guidelines that apply to all work: TDD and Tidy First, Git rules.
  Copilot for JetBrains reads a single personal instructions file and has no `@import`, so they stay in one file.
- **Skills** are step-by-step instructions for one specific task (e.g. "cut a release"). None yet. Add one as
  `skills/<name>/SKILL.md` with `name` and `description` front matter, then re-run the installers.

### Templates

Language and codebase conventions belong to the project, where the team can see and agree on them and agents can
scope them to matching files. `templates/` keeps the master copies; copy one into a project by hand:

- `templates/csharp.md` — C# / .NET style rules. In a project, use it as `.claude/rules/csharp.md` (front matter
  `paths: ["**/*.cs"]`) and `.github/instructions/csharp.instructions.md` (front matter `applyTo: "**/*.cs"`).

## Install

```sh
./install/claude.sh    # Claude Code
./install/copilot.sh   # GitHub Copilot (JetBrains)
```

Both accept `--dry-run` and `--uninstall`, and are safe to re-run. Run them again after adding or removing a skill.

| Source                   | Claude Code               | Copilot (JetBrains)                                                                                                          |
| ------------------------ | ------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| `instructions/global.md` | `~/.claude/CLAUDE.md`     | `~/.config/github-copilot/intellij/global-copilot-instructions.md` and `global-agents-instructions.md` (chat and agent mode) |
| `skills/<name>`          | `~/.claude/skills/<name>` | `~/.copilot/skills/<name>`                                                                                                   |

Links are made per item, so skills installed by other tools stay untouched. A real file at a target is moved to
`<target>.bak.<timestamp>`, never deleted.

Copilot notes:

- Skills in Copilot for JetBrains are in preview: enable them in Settings > GitHub Copilot > Chat > Agent.
- Restart the IDE after installing.
- Your organization's Copilot policy may restrict personal instructions or skills.
- On Windows (Git Bash), enable Developer Mode and `export MSYS=winsymlinks:nativestrict` first, or `ln -s` copies
  files instead of linking them.

## Checking the scripts

There is no CI. After editing the install scripts, run [ShellCheck](https://www.shellcheck.net) locally
(`.shellcheckrc` holds its settings):

```sh
shellcheck install/*.sh
```
