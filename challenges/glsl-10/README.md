# Answer: Soften an edge

```glsl
finalColor = vec4(vec3(smoothstep(0.3, 0.7, uv.x)), 1.0);
```

- `smoothstep(a, b, x)` is 0.0 below a, 1.0 above b, and an S-shaped curve
  between, so the fade starts and ends gently.
- A narrow range, such as `smoothstep(0.49, 0.51, x)`, gives an edge without
  jagged pixels: the usual way to antialias a shape.

**Remember:** `smoothstep(from, to, x)`: 0 before, 1 after, smooth between.
