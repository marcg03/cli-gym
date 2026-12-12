`main.c` keeps 1024 particles in a float texture, one per texel: position in red and green, velocity in blue and alpha. Make `shader.frag` read this texel's `pos` and `vel` from `state`, and write both back after the step.

Build with `make`, run it with `play ./main`.
