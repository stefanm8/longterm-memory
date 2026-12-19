# Compacting project memory

Use the project's own size limit when one exists. Otherwise compact when it takes a search to find the current state, repeated checks crowd out decisions, or a long investigation hides the next action.

## Decide what survives

| Material | Treatment |
| --- | --- |
| A decision that still changes how someone works | Keep one current statement in Working Memory with the reason or source. |
| Unfinished work, a failed check, or a pending decision | Keep the current blocker and next check visible, even if the original day is old. |
| A recent result | Keep a dated summary and the smallest useful pointer to evidence. |
| A resolved incident with useful recovery steps | Link the existing report or save a short topic note under `memory/`. |
| Routine retries and obsolete intermediate states | Collapse into the outcome or omit when allowed. Preserve records subject to retention rules. |

Keep user-authored material, required machine-readable markers, and unique evidence intact. If a log must stay append-only, leave its history in place and use the permitted summary mechanism.

## Move a useful slice of history

1. Re-read the current file and check existing archives for overlap. Choose one subject or a contiguous range of days. Reuse the local naming convention, for example `memory/2026-04-01-to-2026-04-07.md` or `memory/2026-04-03-export-recovery.md`.
2. Check the destination's visibility. A local `MEMORY.md` can be ignored by Git while files under `memory/` are tracked. Keep private details in the original scope. Link to evidence in place when copying it would widen access or duplicate a report.
3. Write the archive first. Keep dates, outcomes, relevant revisions and recovery evidence. Mark superseded decisions as historical. Rebase relative paths from the archive's directory and preserve links to moved sections.
4. Open the archive and check its links. Replace the old detail with a concise, searchable link in an existing section. If a new edit arrived while you worked, merge it before shortening the source.
5. Review the diff, including untracked files. Confirm a fresh reader can identify the current rule, any open work, and the path back to the evidence. Keep local-only files local.

## Example

A week of retries produced one lasting rule, one unresolved check and a useful recovery record. The shorter root file reads as follows.

```markdown
## Working Memory

- The importer reads a batch only after its manifest appears. Upload
  the manifest last. See [the import contract](docs/import.md).
- Retry safety for interrupted uploads is still unverified. Run the
  interruption test on the next staging build.

## Timeseries memory

### 2026-04-07

- Restored the missing batch and verified the row count.
  [April 1–7 recovery and checks](memory/2026-04-01-to-2026-04-07.md)
```

Inside `memory/2026-04-01-to-2026-04-07.md`, the same evidence needs an extra `../` in its link.

```markdown
# Import recovery, 2026-04-01 to 2026-04-07

- April 1–3 — The importer saw the manifest before all chunks arrived.
  Reproduced with two chunks using the [import contract](../docs/import.md).
- April 7 — Published the manifest last and replayed the missing batch.
  Source and staging both contained 8,412 rows. No interruption test ran.
```
