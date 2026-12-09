---
name: longrun
description: How to run a long, unattended, multi-phase build of code with a checkable answer (libraries, engines, CLIs, services) using Code Mode agents until every requirement is verified. Load at the start of any large task.
---

# Long-run build loop (checkable tasks)

You are expected to work for hours without supervision. Quality comes from a loop of small, verified phases, not from
one big attempt. Each phase is ONE `execute` script.

## Phase 0: specify, briefly (at most ~30 minutes)
- Turn the task into `SPEC.md`: a numbered checklist of features (aim for 30+ small items), each with 2–5 concrete
  acceptance checks (input -> expected output).
- If the task names a reference (an existing implementation, a CLI, a library), get expected results **from it**, never
  from memory. Write small probe scripts and keep them under `probes/`, not in the repository root.
- Write `test/run.js` (or the language's equivalent): a tiny runner that executes `test/cases/*` **through the public
  API** and prints `passed/total` plus each failure.
- Decide the module layout and write each module's exports into SPEC.md, so agents can work in parallel.

## Phase 1: thin end-to-end slice (within the first hour)
- The public entry point exists and runs at least one real case end to end. Integration problems show up now, not
  after hours of module work.

## Phase N: build -> verify -> fix (repeat)

```js
// 1. pick the next 2-4 unchecked SPEC.md items that touch DIFFERENT files
const rules = "Only edit your files. Read SPEC.md for the interfaces. Keep every execute call under 90 s, split long " +
  "test runs, never use background, do not finish while anything you started is running. Run node test/run.js before you finish."
const jobs = [
  { file: "src/parser.js", prompt: "..." },
  { file: "src/functions.js", prompt: "..." },
]
// 2. fan out; every agent owns exactly its files and gets a self-contained prompt
const results = await Promise.allSettled(jobs.map((j) =>
  agent(`${j.prompt}\n${rules}\nOnly edit ${j.file}.`, { label: j.file,
    schema: { type: "object", properties: {
      done: { type: "boolean" }, tests: { type: "string" }, notes: { type: "string" } },
      required: ["done", "tests", "notes"], additionalProperties: false } })))
// 3. verify in the script itself, through the public API
const run = await tools.shell({ command: "node test/run.js 2>&1 | tail -40", timeout: 85000 })
return { results, tests: run.output }
```

After the script returns: read the failures, update PROGRESS.md and the SPEC.md checkboxes, commit, start the next
phase. If tests fail, the next phase fixes them before adding features.

## Definition of done: one test per rule
- Every rule the task states about the public interface (formats, rounding, ordering, edge cases, error values) gets
  at least one dedicated, oracle-checked test. A handful of happy-path tests is not evidence.
- Keep a traceability table in PROGRESS.md: rule -> test file/case -> result. A reviewer (or `/goal`) can only accept
  what this table shows; a rule without a passing test is not done.
- Read the task text again before declaring done and check every explicit detail against the table.

## Keep going
- When all current tests pass, add harder cases for the next SPEC.md items (edge cases: empty input, NULL/None, ties,
  errors, nesting, large inputs) and continue. "All green" means "write more tests".
- Add timing checks for anything performance-relevant: a test that passes in 80 s is a failing test.
- Only when every SPEC.md item is checked AND a final sweep of new edge cases passes, write a final summary in
  PROGRESS.md and end.

## Failure modes seen in long runs, and how to avoid them
- **Empty stop:** a turn spent on a huge mental design that ends without any tool call ends the whole run. Act every turn.
- **Never integrated:** hours of specification and module building without a runnable entry point. Integrate in phase 1.
- **Nested background hang:** an agent whose own script moved to the background and then finished leaves the parent
  `agent()` waiting forever. Agents keep execute calls short and never use background.
- **Late agents clobbering files:** an agent from an old fan-out overwrites newer work. Commit per phase; revert stale writes.
- **Leaked internals:** tests that compare after internal normalisation miss wrong public output. Test the public API.
- **Overstated progress:** PROGRESS.md must quote the latest real test output, not a remembered one.

## Rust projects (and Rust compiled to WebAssembly)
- Use a Cargo workspace with a **core library crate** (all logic, unit-tested with `cargo test`), a **CLI crate** for the
  public command-line interface, and a **web crate** for the browser UI. The tests and the UI share the same core.
- Fast loop: `cargo check -p <crate>`; full checks: `cargo test`, `cargo build --release`.
- Cargo locks the target directory: parallel agents that build at the same time wait for each other. Let agents run
  `cargo check -p <their crate>` and `cargo test -p <their crate>`; the main session runs the full build.
- Keep builds small: `CARGO_PROFILE_DEV_DEBUG=0` (disk), no unused dependencies, pinned versions.
- WebAssembly UI: build with `trunk build --release` into `dist/`. Serve `dist/` on a free port
  (`python3 -m http.server <port> --directory dist`) and test it like any browser app (see the `longrun-web` skill).
  Stop the server when you are done.

## Rules that keep long runs healthy
- Agents never edit the same file at the same time. Integration edits happen in a later phase.
- Write large files in pieces: skeleton first, then at most ~300 lines per edit.
- Each agent prompt stands alone: file paths, interfaces, exact acceptance checks, how to test.
- Never replace working code with stubs. Never delete or weaken tests to make the suite pass.
- Keep scratch and probe files out of `src/` and the root; delete them before the final commit.
