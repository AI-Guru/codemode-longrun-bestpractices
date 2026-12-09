Build a spreadsheet application in Rust with enough features to be genuinely useful: editing a grid of cells, formulas with cell references and ranges, the common functions, formatting, sorting, copy and paste, undo, and saving and loading.

Use Code Mode workflows: fan the work out to parallel agents with agent() inside execute scripts.

Interface (required, tests use it):
- A Cargo workspace. `cargo build --release` produces the CLI `target/release/sheet`.
- `sheet eval <in.csv>` reads a sheet as CSV (RFC 4180; first row = row 1, first column = A). A cell is a number, text, or a formula starting with "=". It prints the computed sheet as CSV of the same shape: numbers as plain decimals (up to 15 significant digits), booleans TRUE/FALSE, text as is, errors as #DIV/0! #VALUE! #REF! #NAME? #N/A #NUM!, circular references as #CIRC!.
- A web app in Rust compiled to WebAssembly (egui/eframe or another Rust GUI that runs in the browser): `trunk build --release` run in the project root writes it to `dist/` in the project root (index.html). It sets `window.__ready = true` after boot and exposes `window.__probe()` returning its current state as JSON.
  Probe fields: { rows, cols, selected, cellCount, formulaCount, undoDepth }.

Scope, behaving like Excel for everything listed:
- operators + - * / ^ & = <> < <= > >=, unary minus, percent, parentheses, A1/$A$1/A$1 references, ranges, references to empty cells
- functions: SUM AVERAGE MIN MAX COUNT COUNTA COUNTBLANK PRODUCT ROUND ROUNDUP ROUNDDOWN ABS SQRT POWER MOD INT IF IFERROR AND OR NOT CONCATENATE LEN LEFT RIGHT MID UPPER LOWER TRIM SUBSTITUTE FIND VLOOKUP HLOOKUP INDEX MATCH SUMIF COUNTIF AVERAGEIF SUMPRODUCT
- error propagation and circular-reference detection
- web app: editable grid with formula bar, recalculation on edit, number formats, bold/alignment, column widths, insert/delete rows and columns with reference updates, sort a range, copy/paste with relative references, undo/redo, save/load CSV and a JSON workbook format

Reference: Python with the `formulas` and `openpyxl` packages computes Excel results (`uv run --with formulas --with openpyxl python3 your_script.py`). Use it to get expected values; never guess them.

The work is finished when every item in the scope is implemented and every rule of the interface above has its own test checked against the reference, listed in PROGRESS.md as a table rule -> test -> result with all results passing; the web app is verified by agent-browser checks and screenshots.

Work in the current directory. Ignore all other files and folders.
