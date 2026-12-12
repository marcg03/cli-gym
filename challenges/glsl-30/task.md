`shader.frag` draws a sphere and works out `n`, the unit normal at each pixel (x right, y up, z toward you). Wrap `image.png` around it with equirectangular UVs from `n`: u goes once around the y axis, and the picture's top row is at the top pole.

See it with `play shader.frag`.
