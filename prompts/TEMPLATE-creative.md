<!--
Template for creative or visual tasks (browser apps, simulations, games).
Run it as a plain prompt, NOT with /goal (see README): /goal ends the run as soon as the minimum checks pass.
Replace everything in <angle brackets>.
-->
<Your description of the result, as vivid and specific as you like: what it shows, how it should feel, the realism you expect. Include real-world facts the model may get wrong (shapes, proportions, behaviour).>

Use a workflow with parallel agents to implement that. Run a rather long session to make sure the result is perfect. Start with a first round of planning/designing. Write a specification file. Then implement in stages, testing each stage with agent-browser cli. If there is anything missing in the specification, add it yourself.

Verification contract (a minimum, not the goal; the goal is the result described above):
Delivery: index.html runs from a plain static server without a build step (if you use one, ship the build in dist/ at the project root). `window.__start()` skips any title screen or menu.
Contract: `window.__ready = true` after boot; `window.__probe()` returns
{ fps, <measurable fields for every important element: counts, sizes, states, timings> }.
<optional test hooks, e.g. `window.__camera(theta, phi, distance)`, `window.__timeScale(n)`, `window.__input(key, ms)`>

Minimum gates (agent-browser on index.html, 1920x1080):
1. Boots in under 3 s, zero uncaught errors, fps >= 50.
2. <a probe condition per important feature>
3. <…>
4. Screenshots in shots/: <named views or moments>. Judge them against the description and fix the biggest visible gap.

When the minimum gates pass, keep going: compare your screenshots with the description above, fix the biggest visible gap in realism and detail, and repeat. Record each round with before/after screenshots in PROGRESS.md.

Work in the current directory. Ignore all other files and folders.
