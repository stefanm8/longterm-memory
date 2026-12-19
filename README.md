# Long-term memory

An agent skill for keeping project context in plain Markdown across sessions. A new session starts with one short `MEMORY.md`. Older investigations stay accessible through links in that file.

## Install

With access to this repository, install the skill with the skills CLI.

```sh
npx skills add stefanm8/longterm-memory
```

For a manual Codex installation using GitHub SSH access, clone the repository into your skills directory.

```sh
mkdir -p "${CODEX_HOME:-$HOME/.codex}/skills"
git clone git@github.com:stefanm8/longterm-memory.git "${CODEX_HOME:-$HOME/.codex}/skills/longterm-memory"
```

For another agent, put the folder in its skills directory and keep [SKILL.md](SKILL.md), `assets/`, and `references/` together. The skill needs no database, service, or background process.

## Start in a project

Ask the agent to set up memory in the workspace where it belongs.

```text
Use $longterm-memory to set up project memory here. Merge a short memory
rule into AGENTS.md and seed MEMORY.md from verified project facts.
```

Installing the skill alone leaves projects untouched. The [memory rule](assets/AGENTS.fragment.md) tells future sessions when to read and update the file. The [starter file](assets/MEMORY.md) has two sections.

```markdown
## Working Memory

- The nightly job reads the schedule from the ops repository.
  The copy in the application repository is a test fixture.

## Timeseries memory

### 2026-04-08

- Fixed the empty export on a local branch. All 12 writer tests passed.
  The scheduled run still needs verification.
```

Working Memory answers **what still matters**. Timeseries memory answers **what happened and how we know**. When the scheduled run passes, record that on its actual date. The schedule ownership stays visible after old days are summarized.

## Use it again

| Goal | Request |
| --- | --- |
| Resume | `Use $longterm-memory to pick up the export fix. Check current status before editing anything.` |
| Record a result | `Use $longterm-memory to update today's entry with the checks we ran and what remains blocked.` |
| Compact | `Use $longterm-memory to shorten MEMORY.md. Keep unresolved work visible and link older recovery notes.` |
| Give an agent its own memory | `Use $longterm-memory to set up .agents/agents/reviewer/ with its own memory. Keep workspace memory read-only.` |

A workspace with several repositories can share one file above them. A recurring agent can keep its own checkpoint and history beside its instructions. Existing timestamped or topic-based logs can stay in their current format.

## Files

| File | Purpose |
| --- | --- |
| [SKILL.md](SKILL.md) | Agent instructions for reading, writing and compacting memory |
| [assets/AGENTS.fragment.md](assets/AGENTS.fragment.md) | A short rule to merge into the target project's instructions |
| [assets/MEMORY.md](assets/MEMORY.md) | Empty two-section template |
| [references/examples.md](references/examples.md) | Worked handoffs for a workspace, an existing log and a recurring agent |
| [references/compaction.md](references/compaction.md) | How to shorten the file, preserve evidence and check archive links |
| [agents/openai.yaml](agents/openai.yaml) | Skill display name and description |

Keep actual notes in the target workspace or agent directory. Check which files Git tracks there before archiving anything private. All examples here are fictional.
