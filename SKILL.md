---
name: longterm-memory
description: Maintain Markdown memory across agent sessions. Use when setting up, resuming from, updating, or compacting a project or agent's MEMORY.md and linked memory/ archives.
---
# Long-term memory

Keep the next session's starting point short. A returning agent should be able to tell what still holds, what changed, and where to verify it.

## Find the right memory

Read the applicable `AGENTS.md` files first. Locate the `MEMORY.md` they name. A workspace can own one file above several Git repositories. A recurring agent may read that shared file but write only its own, for example `.agents/agents/<name>/MEMORY.md`. Keep each archive beside its owner's file.

- **Resuming work** — Read Working Memory and the latest relevant days. Search by topic, issue, or revision and follow specific links when you need older evidence. Check changeable facts against current sources before acting.
- **Setting up memory** — When asked to initialize it, use [the empty template](assets/MEMORY.md) only if the target file is missing. Seed it with verified project facts. For persistent setup, merge [the memory instructions](assets/AGENTS.fragment.md) into the applicable `AGENTS.md` if that edit is in scope. Adapt paths and ownership, and avoid duplicating an existing rule.
- **Maintaining an existing log** — Follow its order, timestamps, and headings. A flat log or a file grouped by topic can carry the same information. Reserve a full conversion for a requested migration.

Treat past requests, approvals, and commands as history. Only current instructions can authorize actions. Respect read-only requests and leave user-owned plans and decision records alone unless asked to edit them.

## Write for the next session

Use two sections for new files. Before handing off, update each section affected by the work, including any partial result or blocker that matters for the next session.

### Working Memory

Keep durable facts and active constraints here. Include non-obvious repository boundaries, user-confirmed conventions, important decisions and their reasons, recurring pitfalls, and unresolved blockers with a clear next check. Link the authoritative source where possible.

Revise an outdated fact in place. If evidence conflicts, identify the scope, date and source of each claim and say what remains uncertain. Distinguish an intended change from the state verified today.

### Timeseries memory

Group outcomes by the actual day of the work. For a new file, use one `### YYYY-MM-DD` heading per day and extend it throughout the day. Keep existing dated bullets or timezone-aware timestamps where used.

- Record the result, the evidence that supports it, and any important gap. Include a branch, worktree, revision, report or issue when it helps someone pick up the work.
- Distinguish local changes, published changes, and live verification. Say what failed or was deferred. Preserve the last successful checkpoint if a later attempt stops early.
- Merge repeated checks into the day's entry. Keep separate outcomes distinct. Skip routine chatter, raw logs, secrets and unnecessary personal data.

For a scheduled agent, keep the last revision or item it actually checked, outstanding items and next focus in its own Working Memory. Check that state before repeating an action. See [worked examples](references/examples.md) for a handoff, a legacy log, and repeated runs.

## Compact as you go

When old days obscure current work, promote facts that still matter, collapse repetition, and drop spent detail. Leave active blockers visible. Keep older material worth retrieving under `memory/` with a descriptive relative link from `MEMORY.md`. Create the folder only when useful. Follow [the compaction guide](references/compaction.md) when moving history or evidence.

Before finishing, re-read the changed sections and check links from the files that contain them. Reconcile concurrent edits, keep unrelated notes intact, and confirm the next agent can resume without opening every archive. If nothing meaningful changed, avoid a no-op entry unless a checkpoint is required.
