# Answer: Diffuse heat

```glsl
float next = c + 0.2 * (l + r + d + u - 4.0 * c);
```

- `l + r + d + u - 4c` is the discrete Laplacian: positive where the cell
  is colder than its neighbours' average, so it warms up, and negative
  where hotter.
- The rate must stay at or below 0.25 on a 2D grid, or the step overshoots
  and the grid flickers and blows up.
- Blur, ink, reaction-diffusion and wave simulations use the same stencil.

**Remember:** diffusion: `c + k * (l + r + d + u - 4.0 * c)`, k <= 0.25.
