# Agent Harness

## How to Use This File

Read this file first. It maps the repository; then go straight to the files you need.

## What Is This Repository

A personal collection of [Agent Skills](https://agentskills.io) and OpenCode slash commands, installed into any project with `npx skills`. See [README.md](README.md) for the full list and install commands.

## Deep-Dive Navigation

| Path | Description | Keywords |
|------|-------------|----------|
| _(none — flat repository)_ | | |

## Conventions

- One skill per folder under `.agents/skills/<skill-name>/`, with a `SKILL.md` whose `name` matches the folder name.
- Keep `SKILL.md` under 500 lines; move reference material into `references/` or `scripts/` next to it.
- Commands are thin wrappers in `.opencode/commands/` that load the matching skill; keep the logic in the skill, not in the command.
- Every command file must declare `skill: <skill-id>` in its frontmatter. That field is the mapping `install-commands.sh` uses, so the installer accepts both command names and skill names, and reports skills that have no command.
- Update the skills table in `README.md` when adding, renaming or removing a skill.
- Do not commit personal identifiers (account IDs, project IDs) into skills or commands.

## Running

- Install skills into the current project: `npx skills@latest add m4t1t0/agent-harness`
- Update installed skills in a project: `npx skills update`
- Install slash commands: `./install-commands.sh` (subset: `./install-commands.sh <name ...>`; global: `-g`)
