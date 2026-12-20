---
name: longterm-memory
description: Always use this skill to maintain MEMORY.md on every task and follow-up in every session, even when the user does not mention memory.
license: MIT
---

Read `MEMORY.md` first. Delegate updates to one background agent when available. Pass along findings without pausing the task. Otherwise, update memory yourself.

Before saving in a Git project, run [the skill's Git helper](scripts/exclude-memory.sh) with `sh` from the project root. It keeps notes and archives local via `.git/info/exclude`. If it fails, report why and continue the task without writing memory.

Use the [template](assets/MEMORY.md) for a new file. Aim for **one page, two at most**. Keep bullets short, merge duplicates and correct stale facts as you go. If summaries still run long, move older details to `.agents/memory/WEEK-highlighttitle.md` and leave a one-line summary with a link.

## Working memory

Keep lasting facts, decisions and open blockers. Record how to repeat successful work, including prerequisites, working directory, sign-in steps, credential locations, exact commands or API calls, workarounds and verification checks.

## History

Keep up to **4 working days** and **2 older weekly summaries**, newest first.

- Update one `YYYY-MM-DD` entry per day worked with outcomes and open work.
- On the fifth day, fold the oldest day into its week's summary. Label weeks by date range.
- When a third week appears, drop the oldest. Before removing any entry, move lasting facts and reusable steps into Working memory.
