# Prompts

| File | Kind | Start it with |
|---|---|---|
| `TEMPLATE-checkable.md` | template for tasks with a checkable answer | `/goal <prompt>` |
| `TEMPLATE-creative.md` | template for creative or visual browser apps | plain prompt (no `/goal`) |
| `examples/minisql.md` | SQLite-compatible SQL engine in Node.js (checkable) | `/goal <prompt>` |
| `creative/jumpandrun.md` | 3D side-scrolling platformer | plain prompt |
| `creative/doener.md` | döner skewer in front of a gas burner | plain prompt |
| `creative/doenershop.md` | döner shop with clerk and customers | plain prompt |
| `creative/underwater.md` | deep ocean with a singing blue whale | plain prompt |
| `creative/racing.md` | 3D cyberpunk street racing game | plain prompt |
| `creative/baroque.md` | Baroque falling-block puzzle with procedural music | plain prompt |
| `creative/ecosystem.md` | 3D predator-prey ecosystem with plants | plain prompt |
| `rust/spreadsheet.md` | spreadsheet in Rust/WebAssembly with a CLI for tests | `/goal <prompt>` |
| `rust/daw.md` | MIDI DAW in Rust/WebAssembly with MIDI export/import | `/goal <prompt>` |
| `rust/paint.md` | Photoshop-like paint program in Rust/WebAssembly | `/goal <prompt>` |

**What makes these prompts work:**
- **Checkable prompts** state the exact public API, the scope, a reference the model can run (an oracle), and a done
  criterion that demands breadth: every rule of the interface has its own test checked against the reference, listed
  in PROGRESS.md as rule -> test -> result. A plain "verified by tests" let `/goal` accept runs with only a few dozen
  tests, which then missed explicit rules.
- **Creative prompts** keep an open-ended quality target ("run a rather long session to make sure it is perfect") and
  add measurable checks only as a **minimum** (a `window.__probe()` contract and numbered gates). Gates written as the
  goal become a ceiling.
- **Every prompt asks explicitly for Code Mode workflows with parallel agents.** opencode only starts `agent()` when asked.

Rust prompts need the WebAssembly target and trunk: `rustup target add wasm32-unknown-unknown` and `brew install trunk`
(or `cargo install trunk`).

Every prompt ends with "Work in the current directory". Start opencode inside the project folder you prepared (see the
main README).
