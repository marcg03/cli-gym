`main.c` draws a flat 48x48 grid plane through `shader.vert`, with `time` in seconds. Make it wave: raise each vertex's y by `0.3 * sin(3.0 * x + 2.0 * time)`, where x is its own x.

Build with `make`, run it with `play ./main`.
