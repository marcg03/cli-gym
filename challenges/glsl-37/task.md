`shader.frag` runs the game of life on a texture, one texel per cell, but `cell(offset)` always says dead. Make it return the red channel of the texel at `offset` from this fragment's own texel, wrapping around the edges of the grid.

Build with `make`, run it with `play ./main`.
