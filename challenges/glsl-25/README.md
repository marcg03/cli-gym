# Answer: WebGL 1: no round()

```glsl
floor(x + 0.5)   // instead of round(x)
```

- GLSL ES 1.00 lacks the functions added after GLSL 1.20: `round`,
  `roundEven`, `trunc`, `sinh`/`cosh`/`tanh`, `isnan`, `isinf`,
  `inverse`, `transpose`, `determinant`, `texelFetch`, `textureSize`.
- It has `floor`, `ceil`, `fract`, `mod`, `sign`, `clamp`, `mix`, `step`, `smoothstep`.
- Workarounds: `trunc(x)` is `sign(x) * floor(abs(x))`; matrices: invert on the CPU.

**Remember:** WebGL 1 has no `round`: `floor(x + 0.5)`.
