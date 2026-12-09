Write a web application: a falling-block puzzle game in the spirit of the Baroque. Classic rules: seven pieces made of four squares fall into a 10x20 well, can be moved, rotated and dropped; full rows are cleared; the speed rises with the level; the next piece is previewed and one piece can be held; the game ends when the well overflows. Visually: gilded, ornamented frames, marble and dark wood, candlelight, a painted ceiling sky, pieces as inlaid tiles or jewels, flourishes when rows clear. Acoustically: harpsichord and organ timbres for moving, rotating, dropping and clearing. Musically: an original Baroque soundtrack composed procedurally in real time, with counterpoint, a figured bass, ornaments and cadences, synthesized with the Web Audio API, getting livelier as the level rises. Arrow keys to move and rotate, Space for a hard drop, C to hold, P to pause.

Use a workflow with parallel agents to implement that. Run a rather long session to make sure the game is perfect. Start with a first round of planning/designing. Write a specification file. Then implement in stages, testing each stage with agent-browser cli. If there is anything missing in the specification, add it yourself.

Verification contract (a minimum, not the goal; the goal is the result described above):
Delivery: index.html runs from a plain static server without a build step (if you use one, ship the build in dist/ at the project root). `window.__start()` skips any title screen or menu.
Contract: `window.__ready = true` after boot; `window.__probe()` returns
{ fps, well: {cols, rows, filledCells}, piece: {type, rotation, x, y}, next, hold, level, lines, score, state, gravityMs, audio: {contextState, notesPlayed, voices, tempoBpm, key}, music: {section, chord} }.
`window.__input(key, ms)` holds a key for ms milliseconds so tests can play.

Minimum gates (agent-browser on index.html, 1920x1080):
1. Boots in under 3 s, zero uncaught errors, fps >= 50.
2. All 7 piece types appear within 14 pieces; moving, rotating (with wall kicks), soft and hard drop and hold work.
3. Clearing rows raises lines and score; every 10 lines the level rises and gravityMs falls; overflowing ends the game.
4. Music plays after the first key press: notesPlayed rises, at least 2 voices, chords change, tempoBpm rises with the level.
5. Screenshots in shots/: title screen, a game in progress, a row-clear flourish, game over. Judge them against the description and fix the biggest visible gap.

When the minimum gates pass, keep going: compare your screenshots with the description above, fix the biggest visible gap in realism and detail, and repeat. Record each round with before/after screenshots in PROGRESS.md.

Work in the current directory. Ignore all other files and folders.
