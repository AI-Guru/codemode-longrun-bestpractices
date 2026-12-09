Create an HTML/JS web app. Build a side-scrolling platformer in the hyper realistic tradition. A jump and run with a 3d engine bit side view. All assets shall be procedurally generated. Hand-authored tile level at least 200 tiles wide with pipes, gaps, breakable
bricks, and a flagpole at the end. Parallax backgrounds and a camera that follows the player
smoothly and never scrolls backwards. Momentum-based movement with variable-height jumps.
Patrolling enemies that die when stomped and kill on side contact. Coins, some power-ups,
score, lives. Sound synthesized with the Web Audio API. Arrow keys to move, Space to jump.

Use a workflow with parallel agents to implement that. Run a rather long session to make sure the game is perfect. Start with a first round of planning/designing the scene. Write a specification file. Then implement the game in stages, testing each stage with agent-browser cli. If there is anything missing in the specification, add it yourself.

Verification contract (a minimum, not the goal; the goal is the realistic result described above):
Contract: the page sets `window.__ready = true` after boot and exposes `window.__probe()` returning
{ fps, levelWidthTiles, tileCounts: {pipe, gap, brick, coin, flagpole}, player: {x, y, vx, vy, onGround, big}, cameraX, enemies: [{x, alive}], coins, score, lives, state, audio: {contextState, soundsPlayed} }.
It also exposes `window.__input(key, ms)` that presses a key for ms milliseconds, so tests can drive the game.

Minimum gates (check each through agent-browser on index.html, 1920x1080):
1. Boots in under 3 s with zero uncaught errors; fps >= 50 while running.
2. levelWidthTiles >= 200; at least 3 pipes, 2 gaps, 10 breakable bricks, 30 coins, 1 flagpole.
3. Holding right raises vx gradually (momentum); a short Space tap jumps clearly lower than a long press.
4. cameraX never decreases over a 20 s run including walking left.
5. Stomping an enemy sets alive=false and adds score; side contact costs a life.
6. Hitting a brick from below as big player breaks it; coins and power-ups change score/state.
7. Reaching the flagpole sets state "complete"; losing all lives sets state "gameover".
8. audio.soundsPlayed increases on jump, coin and stomp after the first key press.
9. Screenshots in shots/: start, mid-level with parallax visible, enemy stomp, flagpole; they look like a coherent, lit 3D world, not flat placeholder boxes.

When the minimum gates pass, keep going: compare your screenshots with the description above, fix the biggest visible gap in realism and detail, and repeat. Record each round with before/after screenshots in PROGRESS.md.

Work in the current directory. Ignore all other files and folders.
