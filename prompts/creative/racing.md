Write a web application: a realistic 3D cyberpunk street racing game. A night-time megacity in the rain: neon signs, holographic billboards, wet asphalt with reflections, steam from vents, elevated highways, tunnels and narrow alleys. Arcade handling with a strong sense of speed: the camera pulls back and the field of view widens at high speed, motion blur, speed lines and camera shake. Corners are taken by braking and drifting; a nitrous boost recharges over time. Rival racers with their own lines, civilian traffic, and police who join in when you drive recklessly, with sirens, pursuit cars and roadblocks. Checkpoints that extend your time, laps, lap times, race position, a speedometer and tachometer HUD, a chase camera and a bumper camera, and a rear-view mirror. Engine, tyre, nitrous and siren sounds and a driving synthwave soundtrack, all synthesized with the Web Audio API. All assets procedurally generated. Arrow keys or WASD to drive, Space for the handbrake, Shift for nitrous, C to switch cameras.

Use a workflow with parallel agents to implement that. Run a rather long session to make sure the game is perfect. Start with a first round of planning/designing. Write a specification file. Then implement in stages, testing each stage with agent-browser cli. If there is anything missing in the specification, add it yourself.

Verification contract (a minimum, not the goal; the goal is the result described above):
Delivery: index.html runs from a plain static server without a build step (if you use one, ship the build in dist/ at the project root). `window.__start()` skips any title screen or menu.
Contract: `window.__ready = true` after boot; `window.__probe()` returns
{ fps, drawCalls, car: {speedKmh, rpm, gear, nitro, drifting}, camera: {mode, fov}, race: {lap, laps, position, racers, checkpointTimeLeft, finished}, rivals: [{progress, speedKmh}], traffic, police: {active, units}, audio: {contextState, soundsPlayed} }.
`window.__input(key, ms)` holds a key for ms milliseconds so tests can drive.

Minimum gates (agent-browser on index.html, 1920x1080):
1. Boots in under 3 s, zero uncaught errors, fps >= 50.
2. Holding accelerate passes 150 km/h within 15 s; camera.fov grows with speed; nitrous visibly boosts speed and recharges.
3. Braking while steering at speed sets drifting true; the car stays controllable on the track.
4. At least 5 rivals move along the track and can finish a lap; at least 20 traffic vehicles.
5. Passing a checkpoint adds time; reckless driving activates police with sirens.
6. audio.soundsPlayed increases after the first key press.
7. Screenshots in shots/: starting grid, top speed in the city, a drift, a police chase, the bumper camera. Judge them against the description and fix the biggest visible gap.

When the minimum gates pass, keep going: compare your screenshots with the description above, fix the biggest visible gap in realism and detail, and repeat. Record each round with before/after screenshots in PROGRESS.md.

Work in the current directory. Ignore all other files and folders.
