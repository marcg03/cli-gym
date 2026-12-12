# Answer: Blend two colors

```glsl
finalColor = vec4(mix(stripes, glow, t), 1.0);
```

- `mix(a, b, t)` is `a * (1.0 - t) + b * t`: a at t = 0.0, b at t = 1.0, and
  in between along the way. It works on floats and on whole vectors at once.
- `t` can be anything from 0 to 1: a coordinate, a `smoothstep`, a mask, a
  time-based fade. With a `bool` or `bvec` as `t`, it picks a or b.
- GLSL ES 1.00 has it too. HLSL and many engines call it `lerp`.

**Remember:** `mix(a, b, t)` blends from a to b as t goes from 0 to 1.
