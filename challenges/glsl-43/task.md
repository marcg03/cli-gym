`main.c` draws 10 instances of a cube in one call, but they all land on the same spot. In `shader.vert`, move instance number i to x = 1.5 * i - 6.75, so they stand in a row.

Build with `make`, run it with `play ./main`.
