---
name: longterm-memory
description: Always use this skill for every task and follow-up in every session, even if the user does not mention memory. Read MEMORY.md before starting and keep it current as you work.
---

Read `MEMORY.md` first. Delegate upkeep to one background agent when available. Pass it new findings while continuing the task. Otherwise, tidy memory yourself.

Before saving memory in a Git project, run [the skill's exclusion script](scripts/exclude-memory.sh) with `sh` from the project root. It keeps `MEMORY.md` and `.agents/memory/` local via `.git/info/exclude`, including the variants `memory.md` and `agents/memory/`. If it fails, report why and continue the task without writing memory.

Use [the template](assets/MEMORY.md) for a new `MEMORY.md`. Aim for **one page, two at most**. Use short bullets, merge duplicates and correct stale notes as you go.

If summaries still exceed two pages, move older details to `.agents/memory/WEEK-highlighttitle.md` (e.g. `2026-W24-nightly-exports.md`). Leave a one-line summary with a link.

## Working memory

Keep lasting facts, decisions and open blockers. Save the primitives behind successful work, including prerequisites, working directory, sign-in steps, credential locations, exact commands or API calls, workarounds and verification checks.

## History

Keep up to **4 working days** and **2 older weekly summaries**, newest first.

- Update one `YYYY-MM-DD` entry per day worked with outcomes and unfinished work.
- When a fifth day appears, merge the oldest day into its week's summary. Label each week by date range.
- When a third week appears, drop the oldest. Before removing any day or week, carry lasting facts and reusable steps into Working memory.
