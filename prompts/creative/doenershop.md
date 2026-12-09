Write a HTML/JavaScript/CSS application with a full-page canvas. Build a realistic 3D simulation of a Döner shop: a vertical kebab skewer rotating in front of a gas powered heating element, a counter, a clerk serving, and customers coming in to order. The meat cone is widest at the top and tapers towards the bottom, like a real döner (flat top around the spit, narrow end above the drip tray). The user can orbit the camera with the mouse. Think about it as: Little Computer People but in a Döner-Shop.


Use a workflow with parallel agents to implement that. Run a rather long session to make sure the simulation is perfect. Start with a first round of planning/designing the scene. Write a specification file. Then implement the scene in stages, testing each stage with agent-browser cli. Make sure to include realistic textures, lighting, and animations for the skewer, heating element, clerk, and customers. Use procedural generation for some elements like customer appearances and movements. Ensure that the camera controls are smooth and intuitive for the user.

Verification contract (a minimum, not the goal; the goal is the realistic result described above):
Contract: `window.__ready = true` after boot; `window.__probe()` returns
{ fps, drawCalls, skewer: {rpm, angle}, burner: {glowing}, clerk: {state, ordersServed}, customers: [{id, state, x, z}], queueLength, spawned, served, revenue, simTime }.
`window.__timeScale(n)` speeds up the simulation for tests; `window.__camera(theta, phi, distance)` sets a defined view.

Minimum gates (agent-browser on index.html, 1920x1080):
1. Boots in under 3 s, zero uncaught errors, fps >= 50, drawCalls < 350.
2. With timeScale 10 for 60 s: spawned >= 8, served >= 5, revenue increases, no customer walks through the counter or walls (positions stay inside the floor area).
3. Customer states cycle through entering, queueing, ordering, waiting, leaving; the clerk cycles idle, taking order, slicing, assembling, handing over.
4. At least 6 visibly different customers in one screenshot (procedural variation).
5. Skewer rotates (rpm 2-6), burner glows.
6. Screenshots in shots/: wide view of the shop, queue at the counter, clerk slicing close-up, view through the window from outside. Judge them against the scene description and fix the biggest visible gap before declaring done.

When the minimum gates pass, keep going: compare your screenshots with the description above, fix the biggest visible gap in realism and detail, and repeat. Record each round with before/after screenshots in PROGRESS.md.

Work in the current directory. Ignore all other files and folders.
