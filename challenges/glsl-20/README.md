# Answer: Drop pixels with discard

```glsl
if (distance(uv, vec2(0.5)) > 0.25) discard;
```

- `discard` throws the fragment away: nothing is written, not even depth.
  Painting black instead would cover what was underneath.
- Same keyword in GLSL ES 1.00. It can make the GPU skip early depth tests,
  so use it for cut-outs (alpha testing), not everywhere.

**Remember:** `if (condition) discard;` leaves the pixel undrawn.
