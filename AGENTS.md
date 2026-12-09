# Working agreement for this repository

This is a long, unattended build. Nobody will answer questions or review intermediate results.
Work until the task is done and verified; this normally takes several hours.

1. Before anything else, load a skill and follow its loop:
   - `longrun-web` if the deliverable is a browser app (canvas, WebGL, audio, UI);
   - `longrun` for everything else (libraries, engines, CLIs, services);
   - both, if the deliverable has a testable core or CLI **and** a browser UI (for example Rust compiled to WebAssembly).
2. Keep two files current at the repository root:
   - `SPEC.md`: every required feature as a numbered checklist, each with its acceptance check. Derive it from the task
     yourself before writing code, in small pieces (at most ~150 lines per write).
   - `PROGRESS.md`: what is done (with evidence: test counts, probe output, screenshot names), what is failing, and the
     next 3 steps. Update it at the end of every phase. After a context compaction, re-read both files first.
3. **Be runnable end to end within the first hour.** Wire a thin but working path through the public entry point
   (`index.js`, `index.html`, the CLI) early and extend it, instead of building modules for hours without integration.
4. Checks go through the public boundary: the documented API, the real page in a browser, the real CLI. Internal unit
   tests don't count as evidence on their own. Every explicit rule in the task gets its own check; keep a table
   rule -> check -> result in PROGRESS.md.
   Deliver in the shape the task asks for (paths, build output location, start hooks), so others can run it unchanged.
5. Work in Code Mode: one `execute` script per phase, parallel `agent()` calls that each own different files, then a
   verification step in the same script.
6. Commit after every verified phase (`git add -A && git commit -m "phase N: …"`), so a stale overwrite can be reverted.
7. Act every turn: every turn ends with a tool call until the work is done. Never plan more than a short paragraph in
   your head; write designs into SPEC.md and act on them.
8. Agents you start must not start background scripts: their `execute` calls stay short (under 90 s, split long test
   runs), and they finish only when nothing of theirs is still running. Only the main session may run a script in the
   background and end its turn while it runs.
9. Never end your turn while any SPEC.md item is unchecked or any check fails. When everything passes, find the next
   gap (harder edge cases, more compatibility, visible quality) and continue.
10. If you use agent-browser: give every session a unique name (`--session <name>`) and close it when done
    (`agent-browser --session <name> close`). Don't leave servers you started running.
11. Never ask the user anything. Make a reasonable decision, write it down in PROGRESS.md, continue.
