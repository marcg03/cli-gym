# Answer: Draw a circle

```glsl
float d = distance(uv, vec2(0.5));
finalColor = vec4(vec3(d < 0.25 ? 1.0 : 0.0), 1.0);
```

- `distance(a, b)` is the length of `a - b`. A circle is every point closer
  than its radius to its center.
- `vec3(x)` repeats x three times: white is `vec3(1.0)`.
- `step(0.25, d)` gives 0.0 below 0.25 and 1.0 above, so
  `vec3(1.0 - step(0.25, d))` is the same circle without `?:`.

**Remember:** a circle is `distance(uv, center) < radius`.
