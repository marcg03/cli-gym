# Answer: Repeat a pattern

```glsl
finalColor = vec4(fract(uv.x * 4.0), 0.0, 0.0, 1.0);
```

- `fract(x)` is the part after the decimal point: it climbs from 0 to 1 and
  starts over at each whole number.
- Scale first, then `fract`: `fract(uv * 4.0)` makes a 4x4 grid of cells, each
  with its own 0 to 1 coordinates.
- `mod(x, y)` is the same with any period; `floor(uv.x * 4.0)` tells which cell.

**Remember:** `fract(uv * n)` repeats a pattern n times.
