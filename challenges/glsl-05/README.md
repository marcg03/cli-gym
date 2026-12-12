# Answer: Fix a vector size

```glsl
finalColor = vec4(color, 1.0);
```

- GLSL never converts between vector sizes on its own: a `vec3` can't be
  assigned to a `vec4`. The error reads "cannot convert from vec3 to vec4".
- Constructors take any mix of pieces that add up: `vec4(color, 1.0)`,
  `vec4(uv, 0.0, 1.0)`, `vec4(0.5)`.
- Going down, use swizzles: `finalColor.rgb`, `pos.xy`.

**Remember:** `vec4(rgb, 1.0)` adds the alpha a `vec3` is missing.
