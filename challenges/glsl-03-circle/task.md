In `shader.frag`, `uv` goes from (0, 0) to (1, 1) across the window. Paint white
every pixel whose `uv` is closer than 0.25 to the center (0.5, 0.5), and the
rest black.

See the result with `render shader.frag`.
