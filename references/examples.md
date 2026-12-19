# Writing a useful handoff

The following examples use a fictional export service. Each excerpt belongs to a different memory file.

## Shared workspace

The user confirmed which repository owns the schedule. The fix passed locally, but the next person still needs to check the scheduled run.

```markdown
## Working Memory

- The user confirmed that `ops/` owns the nightly schedule. The copy in
  `exporter/testdata/` is a fixture. Change the [job](ops/jobs/nightly.yml)
  to adjust production timing.
- The empty export fix is local on `fix/empty-export` in `exporter/`.
  Before closing #42, check the first scheduled run for a header-only CSV.

## Timeseries memory

### 2026-04-08

- Reproduced #42 with an empty input. The writer now emits the header.
  All 12 writer tests passed locally. The scheduler was unavailable,
  so the end-to-end check is still open.
```

If the scheduled run succeeds on April 9, remove the open item from Working Memory and record the result under April 9. Keep the ownership rule. The April 8 note remains accurate for that date.

## Existing timestamped log

Keep a timestamped history consistent. If a plan changes, record the correction with its source. Preserve the distinction between the user's target and current state.

```markdown
- 2026-04-08T10:20+02:00 — The user plans to move scheduled jobs to
  `release` after the importer migrates. Checked `ops/jobs/nightly.yml`
  at `19c40af`. The nightly job still follows `stable`.
```

In a topic-based file, update the corresponding branch note in place and put the dated check beside the other job checks. In a workspace with several repositories, identify the affected checkout in each ambiguous entry.

## Recurring agent

An agent reads the workspace's release notes and writes only to its own directory. Two runs advanced the review. The third failed to fetch new commits. The agent's own `MEMORY.md` can stay this short.

```markdown
## Working Memory

- Reviewed `exporter` through `e21dc43`. Next, fetch `origin/main` and
  check CSV quoting in the changes since that revision.
- [#42](issues/42.md) tracks empty input. Check it before opening a duplicate.

## Timeseries memory

### 2026-04-08

- Reviewed `30eaad1..e21dc43`. Added the empty input case to #42.
  The last fetch failed. Later revisions remain unchecked.
```

An unavailable remote leaves a gap. Keep the last verified revision until the next successful review. If the agent has its own line limit, rotation, or progress marker, preserve it during compaction.
