Write a web application that simulates the deep ocean at 500 meters depth on a vast, dark, living canvas. The background is deep indigo fading to midnight blue-black at the bottom. Thousands of tiny white particles drift slowly downward as marine snow, occasionally caught in gentle invisible currents. A blue whale glides slowly across the screen from left to right; large, unhurried, grey-blue on top and pale on the belly. Its tail flukes sweep up and down every few seconds in a powerful, elegant undulation. Every 8 to 10 seconds the whale sings. Visualize the song as expanding pressure waves radiating from its throat; thick soft-edged rings in deep teal, blue-violet and faint gold, each color decaying at a different rate. Where rings overlap they create brief iridescent interference patterns. Marine snow particles shiver and scatter as each wave front passes through. Bioluminescent plankton near the ocean floor light up in cold blue-green as pressure waves sweep over them; a ripple of living light chasing each sound across the bottom of the scene.

Use a workflow with parallel agents to implement that. Run a rather long session to make sure the simulation is perfect. Start with a first round of planning/designing the scene. Write a specification file. Then implement the scene in stages, testing each stage with agent-browser cli.

Verification contract (a minimum, not the goal; the goal is the realistic result described above):
Contract: `window.__ready = true` after boot; `window.__probe()` returns
{ fps, particles, whale: {x, y, flukePhase, length}, songs: {count, lastAt, intervalsSec: []}, rings: [{radius, colors: {teal, violet, gold}}], interference: {active}, plankton: {total, lit}, particlesDisturbed }.
`window.__timeScale(n)` speeds up time for tests.

Minimum gates (agent-browser on index.html, 1920x1080):
1. Boots in under 3 s, zero uncaught errors, fps >= 50 with particles >= 3000.
2. whale.x increases steadily; flukePhase oscillates with a period of 2-5 s; whale length >= 30 % of the screen width.
3. All values in songs.intervalsSec lie between 8 and 10 after at least 4 songs.
4. Each ring's three colour intensities decay at clearly different rates; interference.active is true at least once when rings overlap.
5. particlesDisturbed > 0 while a wave front passes and returns to 0 afterwards; plankton.lit rises behind each wave and fades.
6. Screenshots in shots/: calm scene, the moment of a song, overlapping rings, plankton lighting up. Judge them against the description and fix the biggest visible gap before declaring done.

When the minimum gates pass, keep going: compare your screenshots with the description above, fix the biggest visible gap in realism and detail, and repeat. Record each round with before/after screenshots in PROGRESS.md.

Work in the current directory. Ignore all other files and folders.
