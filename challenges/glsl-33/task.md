`main.c` sends `shader.vert` the seconds since start as `time`. Make the square slide left and right in the vertex shader: shift every vertex's x by `100 * sin(time)` pixels.

Build with `make`, run it with `play ./main`.
