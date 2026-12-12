# Answer: Paint one color

```glsl
finalColor = vec4(1.0, 0.5, 0.0, 1.0);
```

- A fragment shader runs once for every pixel and writes that pixel's color to
  its `out vec4`, here `finalColor`.
- The four values are red, green, blue and alpha, each from 0.0 to 1.0. Alpha
  1.0 is fully opaque.
- GLSL wants float literals in a `vec4`: write `1.0`, not `1`, to stay safe
  on older versions.

**Remember:** the `out vec4` is the pixel's color, as RGBA from 0.0 to 1.0.
