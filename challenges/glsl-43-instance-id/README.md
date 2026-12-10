# Answer: Spread instances apart

```glsl
p.x += 1.5 * float(gl_InstanceID) - 6.75;
```

- Instanced drawing runs the same mesh N times in one draw call;
  `gl_InstanceID` (vertex shader, `int`) says which copy, 0 to N - 1.
- Cast it before mixing with floats: GLSL ES never converts implicitly,
  and being explicit costs nothing in 330.
- Usually each instance reads its own data from a per-instance attribute
  (raylib: `instanceTransform`) or a uniform array indexed by `gl_InstanceID`.

**Remember:** `gl_InstanceID` numbers the copies of an instanced draw.
