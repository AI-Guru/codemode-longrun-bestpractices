---
name: longrun-web
description: How to run a long, unattended build of a browser app (canvas, WebGL, audio, UI) with Code Mode agents, verified through agent-browser and window.__probe(), while keeping the quality bar open-ended. Load at the start of any large web task.
---

# Long-run web build loop

You work for hours without supervision. The checks in the task are a **minimum**, not the goal: the goal is the result
the task describes (realistic, polished, playable). Each phase is ONE `execute` script.

## Phase 0: specify, briefly
- Turn the task into `SPEC.md`: a numbered checklist (aim for 30+ items). Each item has a check:
  - a probe check: `window.__probe().<field>` meets a condition (counts, sizes, states, fps), or
  - a visual check: a named screenshot in `shots/` shows something specific (camera pose / moment described).
- Define the `window.__probe()` fields up front (one plain JSON object, cheap to compute) and set `window.__ready = true`
  once booted.
- Decide the module layout (files under `src/`, one owner each) and write each module's exports into SPEC.md.

## Deliverable shape (others must be able to run and test it)
- The app runs from a plain static server (`python3 -m http.server`) on `index.html` in the project root, with no build
  step. If you use a bundler or compile step, also ship the finished build in `dist/` at the project root.
- A test (or a person) must reach the actual app without guessing: document the start key, and expose
  `window.__start()` that skips title screens and menus.

## Apps compiled to WebAssembly (Rust and others)
- Build into `dist/` (for Rust: `trunk build --release`) and serve that folder on a free port for every check. Expose
  `window.__probe()` and `window.__ready` from the compiled code (for Rust: via `web_sys`/`js_sys` on `window`).
- Canvas-based UIs (egui and similar) have no DOM elements to click: drive them with `agent-browser mouse`/`keyboard`
  commands at known coordinates, and read state through the probe.

## Phase 1: runnable skeleton (within the first hour)
- index.html + modules + `__probe` + `__ready`, booting with zero errors. Integrate early; never build modules for an hour
  without a runnable page.

## Phase N: build -> verify -> look -> fix (repeat)

```js
// 1. pick the next 2-4 unchecked SPEC.md items that touch DIFFERENT files
const rules = "Only edit your file. Keep each execute call under 90 s, never use background. " +
  "Use agent-browser with --session <your-file-name> and close it at the end. Read SPEC.md first."
const jobs = [ { file: "src/terrain.js", prompt: "..." }, { file: "src/audio.js", prompt: "..." } ]
const results = await Promise.allSettled(jobs.map((j) =>
  agent(`${j.prompt}\n${rules}\nOnly edit ${j.file}.`, { label: j.file,
    schema: { type: "object", properties: { done: { type: "boolean" }, evidence: { type: "string" } },
              required: ["done", "evidence"], additionalProperties: false } })))
// 2. verify through the real page (serve the folder if the app uses ES modules)
const sh = (command) => tools.shell({ command, timeout: 85000 })
const S = "--session verify"
await sh(`agent-browser ${S} set viewport 1920 1080 && agent-browser ${S} open http://127.0.0.1:8765/index.html && agent-browser ${S} wait --fn "window.__ready===true" --timeout 8000`)
const errors = await sh(`agent-browser ${S} errors`)
const probe = await sh(`agent-browser ${S} eval 'JSON.stringify(window.__probe())'`)
await sh(`agent-browser ${S} screenshot shots/phase-N.png && agent-browser ${S} close`)
return { results, errors: errors.output, probe: probe.output }
```

Then **look at the screenshot** (read the image), compare it with the task's description, update SPEC.md/PROGRESS.md,
commit, start the next phase. If anything fails, the next phase fixes it first.

## After the minimum checks pass: raise quality
- Compare the screenshots with the task's description. Name the biggest visible gap (realism, lighting, materials,
  proportions, motion, detail), add it to SPEC.md as a new check, fix it, record before/after screenshots in PROGRESS.md.
- Check what gates miss: **proportions** (relative sizes of characters, objects and scene), **real-world shape** (a döner
  cone is widest at the top), and **playability** (an idle player must not die within seconds; the game must be winnable).
- Don't over-correct: avoid oversaturated colours and exaggerated effects. Realistic means plausible, not louder.
- There is always a next gap. End only when a careful review finds nothing worth fixing.

## Failure modes seen in long runs, and how to avoid them
- **Empty stop:** a turn spent on a huge mental design that ends without a tool call ends the whole run. Act every turn.
- **Nested background hang:** agents keep execute calls short and never use background.
- **Session leaks:** every agent-browser session gets a unique name and is closed; servers you start get stopped.
- **Late agents clobbering files:** commit after each verified phase so a stale overwrite can be reverted.
- **Optimising the checks instead of the result:** the probe is evidence, not the product. Spend effort on what the
  description asks for.

## Rules that keep long runs healthy
- Agents never edit the same file at the same time. Integration edits happen in a later phase.
- Write large files in pieces: skeleton first, then at most ~300 lines per edit.
- Each agent prompt stands alone: file paths, interfaces, exact checks, how to verify.
- Never replace working code with stubs. Never weaken a check to make it pass.
- Performance is a check too: measure fps in the probe and keep it >= 50 at 1920x1080.
