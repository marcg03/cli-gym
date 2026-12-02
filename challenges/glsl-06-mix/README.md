# Answer: Blend two colors

```glsl
vec3 blue = vec3(0.0, 0.0, 1.0);
vec3 yellow = vec3(1.0, 1.0, 0.0);
finalColor = vec4(mix(blue, yellow, uv.x), 1.0);
```

- `mix(a, b, t)` is `a * (1 - t) + b * t`: a at t = 0.0, b at t = 1.0, and in
  between along the way. It works on floats and on whole vectors.
- `uv.x` goes from 0.0 to 1.0 left to right, so it makes a good `t`.
- `smoothstep(0.0, 1.0, uv.x)` as `t` gives a softer fade at both ends.

**Remember:** `mix(a, b, t)` blends from a to b as t goes from 0 to 1.
