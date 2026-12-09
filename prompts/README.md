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

**What makes these prompts work:**
- **Checkable prompts** state the exact public API, the scope, a reference the model can run (an oracle), and a done
  criterion ("finished when every item … is verified by tests"). With that, the model specifies, tests and decomposes
  the work on its own.
- **Creative prompts** keep an open-ended quality target ("run a rather long session to make sure it is perfect") and
  add measurable checks only as a **minimum** (a `window.__probe()` contract and numbered gates). Gates written as the
  goal become a ceiling.
- **Every prompt asks explicitly for Code Mode workflows with parallel agents.** opencode only starts `agent()` when asked.

Every prompt ends with "Work in the current directory". Start opencode inside the project folder you prepared (see the
main README).
