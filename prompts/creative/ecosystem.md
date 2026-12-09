Write a web application: a realistic 3D ecosystem simulation. A procedurally generated landscape with hills, a lake and a river, meadows and forest. Plants grow, spread seeds and die. Herbivores (rabbits and deer) graze, drink, flee, mate and age. Predators (foxes and wolves) hunt, rest and reproduce. Energy flows from plants to herbivores to predators, so the populations rise and fall in believable predator-prey cycles without dying out. Day and night and the seasons change the scene and the behaviour. Realistic lighting, procedural models and animations. Live population charts; the user orbits the camera, follows an individual animal, changes the simulation speed and tweaks parameters.

Use a workflow with parallel agents to implement that. Run a rather long session to make sure the simulation is perfect. Start with a first round of planning/designing. Write a specification file. Then implement in stages, testing each stage with agent-browser cli. If there is anything missing in the specification, add it yourself.

Verification contract (a minimum, not the goal; the goal is the result described above):
Delivery: index.html runs from a plain static server without a build step (if you use one, ship the build in dist/ at the project root). `window.__start()` skips any title screen or menu.
Contract: `window.__ready = true` after boot; `window.__probe()` returns
{ fps, simDays, timeOfDay, season, plants, rabbits, deer, foxes, wolves, births, deaths: {starved, eaten, old}, followed }.
`window.__timeScale(n)` speeds up the simulation for tests; `window.__camera(theta, phi, distance)` sets a defined view.

Minimum gates (agent-browser on index.html, 1920x1080):
1. Boots in under 3 s, zero uncaught errors, fps >= 50 at normal speed.
2. With a high time scale for 2 real minutes: no species dies out, herbivores and predators each show at least two population peaks, deaths.eaten > 0, plants regrow after grazing.
3. Day/night and seasons visibly change lighting and vegetation.
4. Following an animal keeps it in view; parameter changes affect the populations.
5. Screenshots in shots/: landscape overview, a hunt, a herd at the lake at dusk, winter, the population charts. Judge them against the description and fix the biggest visible gap.

When the minimum gates pass, keep going: compare your screenshots with the description above, fix the biggest visible gap in realism and detail, and repeat. Record each round with before/after screenshots in PROGRESS.md.

Work in the current directory. Ignore all other files and folders.
