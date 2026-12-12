# Measurement

Source: adapted from pstack `benchmark-checklist` and
`principle-explain-the-number` (MIT, Lauren Tan),
https://github.com/cursor/plugins/tree/main/pstack

Use this before you report, trust or act on a number you measured:
a speedup, a regression, ISR or interrupt latency, jitter, throughput,
stack or heap high-water mark, power draw, an eval score. Answer each
question with evidence from a run, not from reading the code.

A quick ballpark the user asked for needs one run. Still check
questions 4 and 7, and say it is one run. A choice between options is
never a ballpark.

## Before the run

- Write the claim you expect to ship, in its final words ("ISR entry
  latency drops from 410 to 290 cycles at 150 MHz, worst of 10k
  interrupts"). The questions test that sentence.
- Write what result would change the decision, and the noise floor.
- Read the harness. Note what it times, what clock it uses, and what
  it ignores. Know the clock's resolution and overhead (DWT cycle
  counter, SysTick, GPIO toggle on a logic analyser, `clock_gettime`).
- Host-side runs: check `uptime` and `nproc`. If the machine is busy
  and you cannot stop the load, interleave the sides and say so.

## The questions

1. **Why not double?** Name the limiter: CPU, bus, flash wait states,
   cache misses, DMA, peripheral clock, lock contention, the load
   generator. Get it from counters or a profile taken in a separate,
   unreported run: instrumentation changes timing. If a change did not
   move the number, the limiter explains why. Find it before you call
   the change useless.
2. **Was it tuned?** Run every side as it ships: same optimisation
   level, same Kconfig and build flags, release not debug, same clock
   tree, cache and MPU settings, same toolchain version, same data. A
   side on defaults means you compared configurations, not code. Tune
   it, or do not pick a winner from that run.
3. **Did it break limits?** Do the arithmetic. Bytes per second against
   bus or link bandwidth. Cycles against the core clock. Time saved
   against the time the changed piece took: removing a piece that is
   10 % of the run gives at most about 11 % speedup. A result past a
   limit measured something else: a cache hit, a no-op, a bug.
4. **Did it error?** Count failures, retries, dropped frames, CRC
   errors, overruns, missed deadlines. Check outputs are correct, not
   only present. Errors are often fast; timeouts are slow. If the
   harness does not count errors, add the count.
5. **Does it reproduce?** At least 5 runs per side, alternating
   A, B, A, B so warm-up, caches and thermal drift favour neither.
   Report median and range. For real-time claims, report the worst
   case over a stated number of events too: the median does not bound
   a deadline. A gap smaller than run-to-run spread is no difference.
6. **Does it matter?** Next to a micro result, measure the path the
   user or the deadline actually sees, and give the micro result as a
   share of it.
7. **Did it even happen?** Confirm the work ran inside the timed
   region: the interrupt fired, the DMA completed, the bytes reached
   the wire, the result was used. The compiler removes work whose
   result is unused; check the disassembly or use the result.

## Report

- Lead with the verdict: faster, slower, no measurable difference, or
  inconclusive.
- Give number, unit, run count, range (and worst case where a deadline
  applies), and the limiter.
- Say "inconclusive" when you cannot name the limiter, a side ran
  untuned, or you could not check questions 4 and 7. Name the gap.
- Keep run count, spread and limiter with the number wherever it is
  quoted. A number without them is a rumour.
