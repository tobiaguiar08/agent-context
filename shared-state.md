# Shared state and partial failure

Source: adapted from pstack `principle-make-operations-idempotent` and
`principle-separate-before-serializing-shared-state` (MIT, Lauren Tan),
https://github.com/cursor/plugins/tree/main/pstack

Applies to scripts, flashing and provisioning steps, services, agent
sessions that share files, and firmware state that must survive reset.

## Separate before you serialize

When concurrent actors may write the same file, key, branch, register
block or struct, first ask: do they need one shared object, or do they
publish independent facts?

Apply:
- Default: each actor owns its own file, key, directory, buffer or
  queue. Merge only where the state is read.
- Two writers each updating their own field of one `state.json` or one
  struct is still shared mutation.
- Serialize only when one shared target is a real invariant. Then do it
  structurally: single writer, lockfile, sequential phases,
  compare-and-swap, a mutex with a stated owner and ordering.
- Instructions are not concurrency control. "Agents must not edit X at
  the same time" protects nothing.
- "We need a lock" is a smell. Check whether the sharing can go first.

## Make operations idempotent

Every state-changing operation converges to the correct state however
many times it runs and wherever the previous run stopped.

Apply:
- Derive each step from the state that exists, not from what the last
  run meant to do. Read current state, compare with the goal, apply the
  difference.
- Anything a run leaves behind (lock, temp file, half-written record,
  claimed job, partially erased flash page) must be recognisable as
  stale by the next run, by evidence that holds wherever that run
  stopped. A lock with no owner liveness check is not stale-safe.
- Write to a temporary path or the inactive slot, then switch
  atomically (rename, slot swap, commit flag written last).
- The test: what if this runs twice? What if the previous run died at
  every possible point, including power loss mid-write? If the answer
  depends on what was left behind, add a reconciliation step.
