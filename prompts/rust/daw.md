Build a simple but fairly complete DAW for MIDI composition in Rust. No audio tracks: tracks of MIDI notes edited in a piano roll, played back with built-in instrument sounds, and exported as MIDI.

Use Code Mode workflows: fan the work out to parallel agents with agent() inside execute scripts.

Interface (required, tests use it):
- A Cargo workspace. `cargo build --release` produces the CLI `target/release/daw`.
- Project format (also the app's save format), JSON: {"ppq":480,"tempo_bpm":120.0,"time_signature":[4,4],"tracks":[{"name":"Piano","channel":0,"program":0,"volume":100,"pan":64,"mute":false,"notes":[{"pitch":60,"start":0,"duration":480,"velocity":100}]}]} (start and duration in ticks).
- `daw export <project.json> <out.mid>`: Standard MIDI File, format 1, division = ppq. Track 0 holds the tempo and time-signature meta events at tick 0. Then one track per non-muted project track: track name, program change, CC7 volume and CC10 pan at tick 0, then its notes as note-on/note-off (0x80) on its channel; at equal ticks note-offs come first.
- `daw import <in.mid> <out.json>`: the inverse (format 0 or 1).
- `daw quantize <in.json> <grid_ticks> <out.json>`: moves every note start to the nearest grid line, keeping durations.
- A web app in Rust compiled to WebAssembly (egui/eframe or another Rust GUI that runs in the browser): `trunk build --release` run in the project root writes it to `dist/` in the project root (index.html). It sets `window.__ready = true` after boot and exposes `window.__probe()` returning its current state as JSON.
  Probe fields: { tracks, notes, tempoBpm, playing, playheadTick, selectedNotes, undoDepth, audio: {contextState, voicesActive} }.

Scope:
- CLI: export, import (round trip export -> import gives the same notes), quantize
- web app: multiple tracks with name, instrument, volume, pan, mute and solo; piano roll with draw, select, move, resize, delete, copy/paste and a velocity lane; snap to grid and quantize; tempo and time signature; transport with play, stop, loop region and a moving playhead; playback through a built-in synthesizer (Web Audio) with distinct instrument timbres; undo/redo; save/load project JSON; MIDI export and import

Reference: Python with the `mido` package reads and writes MIDI files (`uv run --with mido python3 your_script.py`). Use it to check your exports and to create test inputs.

The work is finished when every item in the scope is implemented and every rule of the interface above has its own test checked against the reference, listed in PROGRESS.md as a table rule -> test -> result with all results passing; the web app is verified by agent-browser checks and screenshots.

Work in the current directory. Ignore all other files and folders.
