# Answer: Cut without if

```glsl
finalColor = vec4(vec3(step(0.5, uv.x)), 1.0);
```

- `step(edge, x)` is 0.0 when x < edge and 1.0 otherwise. Note the order: the
  edge comes first.
- Shaders avoid branches where math does the job: `step` turns a comparison
  into a number you can multiply or `mix` with.
- `1.0 - step(edge, x)` is the other side.

**Remember:** `step(edge, x)`: 0 below the edge, 1 from it on.
