# C (embedded and systems)

Lineage: BARR-C, MISRA C, Linux kernel style, Zephyr coding guidelines.
Scope: judgment a formatter or linter cannot make.

## Tooling owns the mechanics

The repo's `.clang-format` and `.checkpatch.conf` own indentation,
braces, naming, line length and comment style. Zephyr and Linux repos
ship their own; use theirs. Repo config wins over this file. Never
reformat code you are not modifying. Build with `-Wall -Wextra -Werror`
plus static analysis; treat warnings as defects.

## Types and declarations

- Fixed-width `<stdint.h>` types wherever size matters: registers,
  protocol fields, anything crossing an interface. `bool` from
  `<stdbool.h>`.
- `size_t` for sizes and counts, `ptrdiff_t` for pointer differences,
  `uintptr_t` for pointer-integer conversion.
- `static` on every function and file-scope variable that is not
  public. It is the main coupling control in C. One module is one `.c`
  plus one `.h`; the header is the contract.
- `const` on every pointer parameter you do not write through, and on
  read-only tables.
- `volatile` on memory-mapped registers and ISR-shared variables.
  **`volatile` is not atomicity and not a memory barrier.**
- No implicit signed/unsigned conversion. No narrowing without a cast
  and a reason.
- No bitfields for hardware layout (implementation-defined). Use
  masks and shifts.
- Never rely on struct padding, endianness or type size without
  `static_assert`.

## Control flow and structure

- Every `switch` has `default`. Mark each intentional fallthrough.
- Single exit, or the kernel `goto err_*` pattern. Release in reverse
  order of acquisition.
- No recursion unless depth is provably bounded. Bound every loop.
- Function-like macros only when `static inline` cannot do it.
  Parenthesise parameters and body; wrap statements in
  `do { } while (0)`; never pass side-effecting arguments.
- Prefer `enum` and `static const` over `#define` so types are checked.
- Headers: include guard, self-contained, only the public interface.

## Safety and correctness

- Check every failable return value. `(void)` plus a comment when
  deliberately ignored.
- Validate pointers and indices at API boundaries. Assert internal
  invariants.
- **No dynamic allocation after init** on embedded targets. Use static
  allocation, pools or caller-provided buffers.
- No `strcpy`, `strcat`, `sprintf`, `gets`. Use `sizeof` of the
  destination object, never a repeated literal length.
- Avoid undefined behaviour: no signed overflow, no oversized or
  negative shifts, no unsequenced side effects, no uninitialised
  reads, no strict-aliasing violations (use `memcpy` for punning).
- No floating point on FPU-less MCUs. Prefer fixed point and know the
  determinism cost.
- Document any rule deviation in place: rule, justification, risk,
  approver.

## Concurrency, ISRs and timing

Highest-stakes judgment. Code here is **no-tool-zone for generation**:
ISR handlers, synchronisation primitives, memory-mapped register access,
linker scripts and startup code are written or reviewed line by line by
the human. An agent may draft scaffolding around them, not the core.

- Document for every function: reentrant, thread-safe, ISR-safe. If
  not, say what protects it.
- ISRs are short. No blocking, no allocation, no logging. Defer work
  to a task through a queue.
- Sharing with an ISR needs `volatile` **and** atomicity: a critical
  section, an atomic type, or a correct lock-free SPSC structure with
  the right barriers.
- One documented lock per shared resource. Document lock ordering.
- Never block or take a mutex with interrupts disabled or while
  holding a spinlock. Keep critical sections minimal and bounded.
  Consider priority inversion on every RT-path mutex.
- Size each stack deliberately and measure the high-water mark. Avoid
  large stack arrays and VLAs.
- **State the timing contract** on deterministic paths: worst-case
  execution time, worst-case latency, assumptions about bus contention
  and cache state.

## Verify

Compile with warnings as errors. Run static analysis. Test on target or
emulator, not only on the host. A claim of "ISR-safe" needs a stated
reason, not an assumption.
