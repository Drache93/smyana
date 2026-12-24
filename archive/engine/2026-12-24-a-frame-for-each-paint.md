# A frame for each paint (2026-12-24)

A player in Firefox on Windows 11 found the browser build slow, and the camera's movement odd (#143, passed on by
Dominic). Two things in how the browser build ran looked wrong (D-240).

**The frame's pace.** Lobster's `SDLFrame()` (`dev/src/sdlsystem.cpp`) gave each frame back to the browser with
`emscripten_sleep(0)`, which in Emscripten is `setTimeout(resolve, 0)`: a timer, not the screen. So the game drew at
its own pace, unrelated to the browser's paints. Frames drawn between two paints are thrown away, and the ones shown
come at uneven gaps, which reads as a juddering view; on a slow GPU the thrown-away frames are work for nothing. The
Lobster fork now waits for the browser's next paint instead (`WaitForBrowserPaint`, an `EM_ASYNC_JS` that awaits
`requestAnimationFrame`). A hidden tab gets no paints, so the game waits there. The Mac build is unchanged.

**A flag.** Counting the WebGL calls in Chromium (each of the context's methods wrapped from the page), the menu made
about 870 `getParameter(ELEMENT_ARRAY_BUFFER_BINDING)` calls a frame. They came from Emscripten's `-sFULL_ES3`, whose
stand-in for drawing from memory (client-side arrays) asks after every `glBindVertexArray`. Lobster never draws from
memory, so `tools/web/build.sh` drops the flag; the count goes to none and the menu looks the same. Firefox runs WebGL
in another process, where a question to the GPU side can mean a round trip.

Checked: built with Emscripten 7.0.5 and the Lobster fork with the change; the game starts and draws its menu in
Chromium, with each frame on a paint (software drawing, so its speed means nothing). Not yet tried in Firefox on
Windows.

Still there: about 800 `bufferData` and 1000 draws a frame (Lobster's streamed draws, one buffer refill per rect,
line or sprite batch). Batching those is the next thing if Firefox is still slow; then a smaller canvas by default
(the page draws at up to 1.5x the page's pixels, a lot on a Windows screen at 150%), and what `-sASYNCIFY` costs.
