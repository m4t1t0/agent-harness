# Agent Harness

Agent skills and slash commands so your coding agent works the way you expect. Skills follow the open [Agent Skills](https://agentskills.io) format: one folder with a `SKILL.md` per skill.

## Install

```bash
npx skills@latest add m4t1t0/agent-harness
```

Pick the skills you want and the agents to install them on. Skills land in the project's `.agents/skills/` together with a committed `skills-lock.json`, and are discovered natively by OpenCode, Claude Code and any other agent that reads the universal `.agents/skills` location.

## Skills

| Skill | Use it when |
|---|---|
| [`agent-md-template`](.agents/skills/agent-md-template/SKILL.md) | Write or edit an `AGENTS.md` agent instruction file — keeps the instruction-file hierarchy coherent. |
| [`acceptance-test-first`](.agents/skills/acceptance-test-first/SKILL.md) | Drive implementation with acceptance tests written before the code, gated on a contract test suite. |
| [`adversarial-reviewer`](.agents/skills/adversarial-reviewer/SKILL.md) | Tough, critical pre-merge review of a diff through hostile reviewer personas, run by a different model than the one that built the code. (Original by ekreloff, MIT; adapted.) |
| [`port-spike`](.agents/skills/port-spike/SKILL.md) | Promote validated wire-level code from a spike into real packages, with acceptance tests gating the port. |
| [`wire-debug`](.agents/skills/wire-debug/SKILL.md) | Debug gRPC wire mismatches: capture raw HTTP/2 bytes through a TCP tap and byte-diff against a reference client. |
| [`daily-briefing`](.agents/skills/daily-briefing/SKILL.md) | Build the daily picture: calendar events plus every task, for "what's on my plate" questions. |
| [`deep-summary`](.agents/skills/deep-summary/SKILL.md) | Produce an in-depth study-summary PDF of an ingested book: thesis, key ideas, one page per chapter, extended evidence. |
| [`find-skills`](.agents/skills/find-skills/SKILL.md) | Discover and install agent skills from the open ecosystem. |
| [`google-workspace-cli`](.agents/skills/google-workspace-cli/SKILL.md) | Work with Google Drive, Docs, Sheets, Slides, Gmail or Calendar through the `gws` CLI. |
| [`git-commit`](.agents/skills/git-commit/SKILL.md) | Create a git commit following the team's Conventional Commit conventions. (From [CodelyTV/agent-harness](https://github.com/CodelyTV/agent-harness), MIT.) |
| [`human-review`](.agents/skills/human-review/SKILL.md) | Open a file or page in the browser so a human can edit text and send comments back. |
| [`ingest-book`](.agents/skills/ingest-book/SKILL.md) | Ingest a PDF book into a wiki library: convert, distill, cross-link, catalog, delete the PDF. |
| [`memory-agent-md-sync`](.agents/skills/memory-agent-md-sync/SKILL.md) | Keep ancestor `AGENTS.md` navigation in sync when a markdown file under `memory/` changes. |
| [`skill-harness-policy`](.agents/skills/skill-harness-policy/SKILL.md) | Where new skills are created and how they reach projects: edit in agent-harness, install with `npx skills`, never edit installed copies. |
| [`improve-codebase-architecture`](.agents/skills/improve-codebase-architecture/SKILL.md) | Scan a codebase for deepening opportunities, present them as a visual HTML report, then grill through the pick. (From [mattpocock/skills](https://github.com/mattpocock/skills); Mermaid `securityLevel` hardened per Snyk E004.) |
| [`modern-web-guidance`](.agents/skills/modern-web-guidance/SKILL.md) | Retrieve current web-platform best practices before writing UI, CSS or client-side JS. |
| [`no-ai-slop`](.agents/skills/no-ai-slop/SKILL.md) | Edit drafts into sharper, more human writing, or detect AI-slop patterns. |
| [`summarize`](.agents/skills/summarize/SKILL.md) | Summarize one book from a wiki library, or synthesize a topic across books with inline sources. |
| [`task-management`](.agents/skills/task-management/SKILL.md) | Create or edit tasks anywhere, loading the right memory context first. |
| [`wiki`](.agents/skills/wiki/SKILL.md) | Ingest sources into a wiki, query existing knowledge, or lint the knowledge base. |

## Commands (OpenCode)

Thin slash-command wrappers that invoke the matching skill. Each wrapper declares the skill it wraps with `skill: <skill-id>` in its frontmatter, which is the mapping the installer uses.

```bash
./install-commands.sh                             # all commands into .opencode/commands/
./install-commands.sh human-review ingest-book    # a subset, by command name
./install-commands.sh human-review git-commit     # by skill name; skills without a command are reported
./install-commands.sh -g                          # globally, into ~/.config/opencode/commands/
```

Not every skill needs a command. Add one only when you want a fixed, repeatable invocation with arguments: create `.opencode/commands/<name>.md` with `skill: <skill-id>` in the frontmatter, and the installer picks it up automatically.

## Update

When the skills here change, pull them into a project that installed them:

```bash
npx skills update
```

`npx skills check` shows pending updates and any local edits first. In a fresh clone of a project, `npx skills install` restores the skills from the committed `skills-lock.json`.

## Recommended third-party skills

These live in their own repos and update on their own schedule, so they are not vendored here. Install them directly where you need them:

```bash
npx skills@latest add mattpocock/skills       # Matt Pocock's engineering set: grilling, tdd, to-spec, implement, research, retro, code-review...
npx skills@latest add codelytv/agent-harness  # Codely's harness: deterministify, create-rule, git-commit, create-pull-request, create-plan...
```
