`shader.frag` spreads heat on a grid: `c` is this cell, `l` `r` `d` `u` its four neighbours. Set `next` so heat flows from hot to cold, at rate 0.2, with the usual 5-point stencil.

Build with `make`, run it with `play ./main`.
