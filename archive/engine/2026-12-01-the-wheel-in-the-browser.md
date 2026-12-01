# The wheel in the browser (2026-12-01)

Dominic found the zoom stuck far out in the browser build. Lobster's `sdlsystem.cpp` reads a wheel event as
`int(event.wheel.y)` and, under Emscripten, then makes it `y > 0 ? 1 : -1`, so a fraction of a step (all a trackpad
sends) is a step out. SDL3 gives a pixel-mode wheel event deltaY / 100 steps.

The fix for the jam is in the page, not the engine: `tools/web/shell.html` listens for `wheel` on the window in the
capture phase, stops the browser's own events reaching SDL's listener on the canvas, and sends the canvas synthetic
events of exactly 100 px, one per step (the touch pinch already did the same). Checked in Chromium with a stand-in
page: 30 small scrolls up gave 3 steps in, 30 down gave 3 out, a single mouse notch 1, sideways swipes none. Before,
the 30 up would have been 30 steps out.

After the jam: in the Lobster fork, add the wheel's fractions up and drop events that come to nothing.
