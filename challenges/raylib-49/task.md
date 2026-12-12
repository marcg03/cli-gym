`main.c` runs the game of life on the GPU: each frame the shader reads `src` and writes the next generation into `dst`. But the grid never changes. Fix it.

Build with `make`, run it with `play ./main`.
