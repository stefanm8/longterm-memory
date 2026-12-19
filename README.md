# Long-term memory

An [agent skill](SKILL.md) for keeping `MEMORY.md` to **one page, two at most**. Working memory preserves important facts and reusable steps. History keeps up to four days of work and two older weekly summaries.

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

## Install

```sh
npx skills add stefanm8/longterm-memory
```

For a manual Codex installation with GitHub SSH access, run

```sh
mkdir -p "${CODEX_HOME:-$HOME/.codex}/skills"
git clone git@github.com:stefanm8/longterm-memory.git "${CODEX_HOME:-$HOME/.codex}/skills/longterm-memory"
```

## Set up a workspace

Ask your agent to use the [starter file](assets/MEMORY.md) and [memory rule](assets/AGENTS.fragment.md).

```text
Use $longterm-memory to set up MEMORY.md here and merge the memory
rule into AGENTS.md. Preserve existing notes and instructions.
```
