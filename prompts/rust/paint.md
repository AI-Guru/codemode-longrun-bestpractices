Build a Photoshop-like painting program in Rust with enough features to be genuinely useful: layers with blend modes, brushes and shapes, selections, fill, filters, transforms, undo, and opening and saving images.

Use Code Mode workflows: fan the work out to parallel agents with agent() inside execute scripts.

Interface (required, tests use it):
- A Cargo workspace. `cargo build --release` produces the CLI `target/release/paint`.
- `paint run <script.json> <out.png>` runs a drawing script and writes the flattened image as an 8-bit RGBA PNG. Script: {"width":W,"height":H,"background":[r,g,b,a],"ops":[...]}. Ops (colors are [r,g,b,a], 0-255):
  {"op":"layer_new","opacity":0..1,"blend":"normal|multiply|screen|overlay|darken|lighten|difference|add"} adds a transparent layer on top and selects it; {"op":"layer_select","index":i} (0 = background);
  {"op":"fill_rect","x","y","w","h","color"}; {"op":"fill_ellipse","cx","cy","rx","ry","color"} (pixel centres inside the ellipse); {"op":"line","x0","y0","x1","y1","color"} (1 px Bresenham); {"op":"flood_fill","x","y","color","tolerance"} (4-connected, max channel difference); all without anti-aliasing, composited source-over onto the active layer;
  {"op":"filter","name":"invert|grayscale|brightness|contrast|threshold|box_blur|gaussian_blur","amount":n} on the active layer (grayscale = round(0.299R+0.587G+0.114B); brightness adds amount; contrast (v-128)*amount+128; threshold on that luma; box_blur radius, gaussian_blur sigma, edges clamped; alpha unchanged);
  {"op":"flip","dir":"h|v"}, {"op":"rotate90"} (clockwise), {"op":"resize","width","height","method":"nearest|bilinear"}, {"op":"crop","x","y","w","h"} on the whole document.
  Flattening composites the layers bottom to top with their opacity and the W3C separable blend formulas.
- A web app in Rust compiled to WebAssembly (egui/eframe or another Rust GUI that runs in the browser): `trunk build --release` run in the project root writes it to `dist/` in the project root (index.html). It sets `window.__ready = true` after boot and exposes `window.__probe()` returning its current state as JSON.
  Probe fields: { width, height, layers: [{name, opacity, blend, visible}], activeLayer, tool, zoom, undoDepth, selection }.

Scope:
- CLI: every op above, exactly as defined
- web app: canvas with zoom and pan; brush (size, hardness, opacity, anti-aliased), eraser, line, rectangle, ellipse, bucket fill, eyedropper, move; rectangle, ellipse and magic-wand selections; layers panel (add, delete, reorder, visibility, opacity, blend mode); filters and transforms from the menu; color picker with recent colors; undo/redo; open and save PNG

Reference: Python with Pillow and numpy (`uv run --with pillow --with numpy python3 your_script.py`) can produce expected images for the ops; compare pixel by pixel with a small tolerance for blurs.

The work is finished when every item in the scope is implemented and every rule of the interface above has its own test checked against the reference, listed in PROGRESS.md as a table rule -> test -> result with all results passing; the web app is verified by agent-browser checks and screenshots.

Work in the current directory. Ignore all other files and folders.
