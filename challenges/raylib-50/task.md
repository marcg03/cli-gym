`main.c` runs the game of life on the GPU, but each step reads and writes the same render texture `state`. Depending on the GPU and driver, that looks like life, garbage or a frozen grid. Make it correct on every GPU.

Build with `make`, run it with `play ./main`.
