# Long-term memory

An [agent skill](SKILL.md) that keeps project context in one or two pages of Markdown. **Working memory** preserves what the next session needs to know. **History** covers the last four working days and two earlier weeks.

## Install for one project

Run this from the project root with GitHub access to this repository.

```sh
npx -y skills add stefanm8/longterm-memory -a codex -y
```

The installer writes to `.agents/skills/longterm-memory/` and updates `skills-lock.json`. Global skills and existing project instructions stay unchanged.

Invoke `$longterm-memory` directly or copy the [one-line reminder](assets/AGENTS.fragment.md) into your project's `AGENTS.md` to use it on every task.

## Example MEMORY.md

```markdown
## Working memory

- Sign in with the team SSO profile. Find the backup credential in the
  team's password manager under “Staging”.
- From `exporter/`, run `.venv/bin/python -m pytest -q tests/test_csv.py -k multiline`.
  Only the virtual environment has pytest. Both selected tests should pass.

## History

- 2026-06-18 — Fixed CSV quoting locally. Staging verification is open.
- 2026-06-17 — Reproduced the failure with a multiline field.
- 2026-06-16 — Verified the overnight export schedule.
- 2026-06-15 — Added a regression test for empty exports.
- 2026-06-08 to 2026-06-14 — Restored [nightly exports](.agents/memory/2026-W24-nightly-exports.md) and verified row counts.
- 2026-06-01 to 2026-06-07 — Moved staging sign-in to team SSO.
```

When work resumes on June 19, June 15 moves into a weekly summary. June 1–7 drops out, and the sign-in steps stay in Working memory. If the file still exceeds two pages, the agent moves older details to `.agents/memory/` by ISO week and topic, leaving a short link.

## Local Git exclusions

Before saving, the agent runs [the Git helper](scripts/exclude-memory.sh) from the project root. It adds missing rules for `MEMORY.md`, `memory.md`, `.agents/memory/` and `agents/memory/` to Git's local `info/exclude`. It preserves existing rules, the shared `.gitignore` and the index.

If Git already tracks notes or overrides an exclusion, the agent reports the affected paths and continues the task without saving memory. On first save it uses the [two-section template](assets/MEMORY.md).

## License

[MIT](LICENSE) © 2026 Stefan Mihartescu
