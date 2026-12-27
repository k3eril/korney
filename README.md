# Korney

Korney is a portable Russian UX writing and Russian-to-English UI localization
skill. Its source of truth is [`korney/`](korney/). The same complete skill is
mirrored into `.claude/skills/korney/` and `.opencode/skills/korney/` so the
repository works when opened directly in Claude Code or OpenCode.

## Use in a repository

Clone this repository, then run `./install.sh project` from the target project's
root, passing this repository's path as the second argument:

```sh
/path/to/korney-repo/install.sh project /path/to/target-project
```

The installer copies the skill to `.claude/skills/korney/` and
`.opencode/skills/korney/`. Both agents can then discover it from the project.

## Install for your user account

```sh
/path/to/korney-repo/install.sh user
```

This installs to `~/.claude/skills/korney/` and
`~/.config/opencode/skills/korney/`. OpenCode also supports adding this repository
as a custom skill directory in its configuration. Claude Code and OpenCode both use
the standard `SKILL.md` format; all relative references are included with the skill.

## Keep agent copies in sync

After editing `korney/`, run:

```sh
./sync.sh
```

To check whether the mirrors match the source:

```sh
./sync.sh --check
```

## Contents

- `SKILL.md` — mode selection, workflow, constraints, and output formats.
- `references/` — language, component, safety, localization, and review guidance.
- `assets/glossary-template.csv` — starter glossary for project terminology.
- `evals/cases.md` — behavior examples for manual quality checks.
