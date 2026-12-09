# Code Mode long-run best practices

Get **long, productive, one-shot sessions** out of [opencode](https://github.com/anomalyco/opencode) Code Mode: one
prompt, several hours of autonomous work by parallel agents, and a result that is verified rather than just claimed.

Everything here comes from an experiment with 37 one-shot runs of opencode 2.4.6 and Qwen4 35B, on two task families:
a SQLite-compatible SQL engine and four browser simulations. The rules in `AGENTS.md` and the skills address failure
modes that actually happened. See [Why it works](#why-it-works).

## What's inside

```
AGENTS.md                         working agreement opencode loads into every session
.opencode/skills/longrun/         skill: long-run loop for tasks with a checkable answer
.opencode/skills/longrun-web/     skill: long-run loop for browser apps (agent-browser + window.__probe)
opencode.example.json             config with full Code Mode enabled and an OpenAI-compatible provider
prompts/                          templates, the four creative prompts, and an example of a checkable task
tools/ab-sessions.sh              agent-browser session hygiene (list / close / count)
```

## Setup

### 1. Install opencode (2.4.3 or newer)

Code Mode agents (`agent()`, `llm()` in scripts) need **opencode ≥ 2.4.3**.

```bash
curl -fsSL https://opencode.ai/install | bash      # or: opencode upgrade
opencode --version                                  # must print v2.4.3 or higher
```

### 2. Enable full Code Mode

Code Mode is opencode's `execute` tool: the model writes one JavaScript program that calls tools and starts sub-agents.
Two experimental flags unlock the parts long runs need:

| Flag | What it adds |
|---|---|
| `full_codemode` | file tools and `shell` inside scripts, `Bun.file`/`Bun.write`; **background scripts** (a script longer than 2 min keeps running and reports back later) |
| `codemode_agents` | `agent(prompt, {schema, agent, model, label, retries})`, `agent.start()` workers with multi-turn `ask()`, and `llm()` single calls, all with JSON-schema results |

Both are **off by default in release builds**. Enable them in the project's `opencode.json`:

```json
"experimental": { "full_codemode": true, "codemode_agents": true }
```

or for a single shell: `export OPENCODE_FLAGS=full_codemode,codemode_agents`.

### 3. Configure the model

Copy `opencode.example.json` to `opencode.json` and fill in your provider. The API key comes from the environment, never
from the file:

```bash
export MY_API_KEY=...        # referenced as {env:MY_API_KEY} in opencode.json
```

The model needs tool calling. `"id"` is the model name exactly as your endpoint lists it; the key under `models` is the
short name used in `"model": "myprovider/mymodel"`.

### 4. Prepare a project folder per run

```bash
mkdir ~/work/myproject && cd ~/work/myproject
git init -q                                               # the skills commit after every verified phase
cp -R /path/to/codemode-longrun-bestpractices/AGENTS.md \
      /path/to/codemode-longrun-bestpractices/.opencode .
cp /path/to/codemode-longrun-bestpractices/opencode.example.json opencode.json   # then edit it
git add -A && git commit -qm "scaffold"
```

### 5. Smoke test

Start `opencode` in the folder and send:

```
Create hello.txt containing the single word hi. Use a Code Mode execute script that calls agent() once to write the file, then verify by reading it.
```

You should see an `execute` call with an `agent()` inside and a child session. If the model calls tools directly instead,
the flags aren't active: check the opencode version and `opencode.json`.

### 6. Start the run

Pick a prompt from `prompts/` (or write one from a template) and choose the recipe for the task type:

| Task | Examples | Prompt | How to start |
|---|---|---|---|
| **Checkable**: a library, engine, CLI or service with a reference to test against | `prompts/examples/minisql.md` | `TEMPLATE-checkable.md` | in the TUI: `/goal <prompt>` |
| **Creative / visual**: a browser app whose quality you judge by looking | `prompts/creative/*.md` | `TEMPLATE-creative.md` | in the TUI: paste the prompt **without** `/goal` |

**Run each long session in its own opencode instance**, ideally with its own data directory:

```bash
export XDG_DATA_HOME=~/.local/share/opencode-runs/myproject   # own database for this run
export AGENT_BROWSER_NAMESPACE=lr-myproject                   # own agent-browser namespace (web apps)
opencode
```

Expect 2–6 hours. Leave it alone: no follow-up prompts are needed.

### 7. After the run

```bash
tools/ab-sessions.sh list lr-myproject    # leftover agent-browser sessions?
tools/ab-sessions.sh close lr-myproject   # close them
tools/ab-sessions.sh count                # Chrome-for-Testing processes still running
```

Then review the result yourself (see [Review before trusting](#review-before-trusting)).

## Why it works

Results from the experiment (one prompt per run, no human input):

**Checkable task (SQL engine, 255 hidden tests, three runs per setup):**

| Setup | Hidden tests (mean) | Failures | How runs ended |
|---|---|---|---|
| bare prompt | 212 | 0 | stopped at a milestone, finished, time cap |
| AGENTS.md + skill | 156 | 1 never integrated | time cap ×3 |
| `/goal` only | 231 | 0 | **hung ×3** on orphaned background jobs |
| **AGENTS.md + skill + `/goal`** | **234** | **0** | reviewer accepted ×2, time cap |

**Creative tasks (4 browser apps, blind-rated screenshots, score out of 30):**

| Prompt | Mean score | Runtime |
|---|---|---|
| original prompt | 18.0 | 84–187 min |
| rewritten as gates + `/goal` | 16.3 | 53–216 min |
| **original + checks as a minimum + AGENTS.md/skill, no `/goal`** | **20.3** | **193–300 min** |

**What this means:**
- **A verifiable task makes the model capable.** An exact contract, a reference to test against and a done criterion let
  even a bare prompt decompose the work, write its own spec and test itself.
- **`/goal` keeps checkable runs honest and cuts creative runs short.** Its reviewer turns premature stops into
  continuations and accepts only evidence. But it ends the run as soon as the objective is verifiably met. For visual
  quality the measurable minimum then becomes the ceiling.
- **The rules in AGENTS.md and the skills prevent specific failures:**
  - acting every turn prevents empty stops;
  - "runnable within the first hour" prevents never-integrated runs;
  - "agents never start background scripts" prevents hangs;
  - commits recover from stale overwrites;
  - testing at the public boundary catches leaked internals.

### Second test series: six new tasks

Each task ran twice: once with a plain baseline prompt and once with the full best-practice package.
- **Creative tasks:** prompt + minimum contract + AGENTS.md/skills.
- **Rust tasks:** contract + oracle + AGENTS.md/skills + `/goal`.

The Rust tasks were scored with hidden oracle test suites; all UIs were rated blind.

| Task | Hidden tests (baseline / best practice) | Blind UI score (baseline / best practice) |
|---|---|---|
| cyberpunk racing | – | **15** / 3 (best-practice run hung) |
| Baroque falling blocks | – | 19 / **23** |
| 3D ecosystem | – | 10 / **20** |
| spreadsheet (Rust) | 131 / **147** of 166 | 14 / **19** |
| MIDI DAW (Rust) | **83** / 48 of 83 | 18 / **22** |
| paint program (Rust) | **101** / 75 of 147 | **21** / 20 |

**Lessons, now built into AGENTS.md, the skills and the templates:**
- **Weak evidence lets `/goal` stop too early.** "Verified by tests" was too weak: `/goal` accepted two runs after a few
  dozen self-written tests, and both then missed rules the prompt stated explicitly. Now every interface rule needs its
  own oracle-checked test, listed in a rule -> test -> result table.
- **Fix the deliverable shape.** Some runs built into the wrong folder, needed a bundler, or hid the game behind a title
  screen. Now prompts require static serving (or a root `dist/`) and a `window.__start()` hook.
- **Creative runs without `/goal` can end early** (one hang, one empty stop). Where they ran through, they were clearly
  better. Watch them, or rerun.

## Pitfalls

- **Don't use `opencode run` for long Code Mode work.** It exits at the first idle and kills background scripts the model
  is still waiting for. Use the TUI, or drive `opencode serve` through its API (`POST /api/session`, then
  `/api/session/:id/prompt` or `/api/session/:id/command` with `{"name":"goal","text":…}`) and treat a run as finished
  only when it is idle **and** no job is running.
- **`opencode run "/goal …"` doesn't start a goal.** It sends the text as a plain prompt. Start goals in the TUI or via
  `session.command`.
- **A second opencode server on the same database pauses every active `/goal`** ("The server restarted while the goal was
  active"). Use one data directory per run (`XDG_DATA_HOME`), or don't start other instances meanwhile.
- **`/goal` objectives are limited to 4,000 characters.**
- **agent-browser sessions leak.** Models open a session per check and rarely close them; one night peaked at 26 Chrome
  processes. Use a namespace per run and clean up (`tools/ab-sessions.sh`). Models also leave their own
  `python -m http.server` processes running.
- **Gates check rules, not quality.** A platformer passed "side contact costs a life" while killing an idle player within
  seconds. Put playability, proportions and real-world shapes into the description.

## Review before trusting

Hidden scores and the model's own `PROGRESS.md` overstate quality. In the experiment, reviews found:
- internal value types leaking through the API;
- regressions in basic features;
- joins taking over 100 s;
- uncommitted transactions written to disk;
- progress files claiming test results the code no longer had.

Check generalisation with inputs the model never saw, look at the result in a real browser (or have it judged blind),
and skim the structure before building on it.
