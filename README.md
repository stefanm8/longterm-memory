# Long-term memory

An [agent skill](SKILL.md) for keeping `MEMORY.md` to **one page, two at most**. Working memory preserves important facts and reusable steps. History keeps up to four days of work and two older weekly summaries.

## Install for this project

Run this from the project root with GitHub access to the repository.

```sh
npx -y skills add stefanm8/longterm-memory -a codex -y
```

This installs the skill in `.agents/skills/longterm-memory/` and updates `skills-lock.json`. It leaves global skills, `AGENTS.md` and existing memory untouched.

Invoke `$longterm-memory` directly. To make it a standing instruction for every task, copy the [optional reminder](assets/AGENTS.fragment.md) into your project's `AGENTS.md` once. Codex reads project instructions at startup. The fragment has no effect on its own.

## Keep memory local

Before saving a note in a Git project, the agent runs [the exclusion helper](scripts/exclude-memory.sh). It adds missing rules for `/MEMORY.md`, `/memory.md`, `/.agents/memory/` and `/agents/memory/` to the repository's local `.git/info/exclude`. It preserves existing rules and leaves the shared `.gitignore` and Git index untouched.

If Git already tracks a memory file or another rule overrides the exclusion, the agent reports the affected paths and continues the task without writing memory. On the first successful save, the agent can create `MEMORY.md` from the [starter file](assets/MEMORY.md).

If the file still exceeds two pages after summarizing, move older details to `.agents/memory/WEEK-highlighttitle.md`. Use the ISO week of the work and a short, hyphenated title. Leave a one-line summary and a link in the relevant section.

## Example MEMORY.md

```markdown
## Working memory

- Sign in to staging with the team SSO profile. The backup credential
  is in the team's password manager under “Staging”.
- To check CSV quoting, run `.venv/bin/python -m pytest -q tests/test_csv.py -k multiline`
  from `exporter/`. Only the project's virtual environment has pytest
  installed. Both selected tests should pass.

## History

- 2026-06-18 — Fixed CSV quoting. Staging verification is still open.
- 2026-06-17 — Reproduced the export failure with a multiline field.
- 2026-06-16 — Verified that scheduled exports run overnight.
- 2026-06-15 — Added a regression test for empty exports.
- 2026-06-08 to 2026-06-14 — Restored [nightly exports](.agents/memory/2026-W24-nightly-exports.md) and verified row counts.
- 2026-06-01 to 2026-06-07 — Moved staging sign-in to team SSO.
```

On June 19, add one entry for the day's work. June 15 moves into a new weekly summary. As more days from that week roll off, merge them into the same summary. June 1–7 drops out, but the sign-in instructions stay in Working memory.
