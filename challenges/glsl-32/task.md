`shader.frag` reads `in float shade`, which nothing provides yet, so raylib falls back to its default shader. Make `shader.vert` pass each vertex's x position divided by 400 as `shade`.

Build with `make`, run it with `play ./main`.
