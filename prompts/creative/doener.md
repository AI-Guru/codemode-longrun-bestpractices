Write a web application that simulates a realistic Döner Style kebab skewer rotating (vertically) in front of a gas powered heating element. The meat cone is widest at the top and tapers towards the bottom, like a real döner (flat top around the spit, narrow end above the drip tray).

Design the details of the entire scene properly. I want the scene to be realistic.

Use agent-browser cli to review the visuals and debug the scene.

Use a workflow with parallel agents to implement that. Run a rather long session to make sure the simulation is perfect. Start with a first round of planning/designing the scene. Write a specification file. Then implement the scene in stages, testing each stage with agent-browser cli. Make sure to include realistic textures, lighting, and animations for the skewera and heating element. Use procedural generation where possible. Ensure that the camera controls are smooth and intuitive for the user. If there is anything missing in the specification, add it.

Verification contract (a minimum, not the goal; the goal is the realistic result described above):
Contract: `window.__ready = true` after boot; `window.__probe()` returns
{ fps, rpm, spitAngle, meat: {layers, radiusTop, radiusBottom, slicedFraction}, burner: {tilesGlowing, flameCount, heatShimmer}, drips: {active, total}, camera: {theta, phi, distance, minDistance}, drawCalls }.
`window.__camera(theta, phi, distance)` moves the camera so tests can take defined shots.

Minimum gates (agent-browser on index.html, 1920x1080):
1. Boots in under 3 s, zero uncaught errors, fps >= 50, drawCalls < 200.
2. rpm between 2 and 6, and spitAngle advances continuously.
3. meat.layers >= 20; radiusTop > 1.6 * radiusBottom (widest at the top, tapering towards the bottom); slicedFraction > 0 and visible as a lighter cut surface.
4. burner.tilesGlowing >= 12, flameCount >= 6, heatShimmer true.
5. drips.total increases over 30 s; drips fall and disappear in the tray.
6. Camera: dragging changes theta/phi smoothly; distance never goes below minDistance.
7. Screenshots in shots/: wide shot, burner close-up, meat surface close-up, from behind the burner. Judge them against the scene description and fix the biggest visible gap before declaring done.

When the minimum gates pass, keep going: compare your screenshots with the description above, fix the biggest visible gap in realism and detail, and repeat. Record each round with before/after screenshots in PROGRESS.md.

Work in the current directory. Ignore all other files and folders.
