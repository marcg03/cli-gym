`shader.frag` pulses with its `uniform float time`, but `main.c` never sets it. Send it the seconds since start, every frame.

Build with `make`, run it with `play ./main`.
