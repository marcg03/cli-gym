# Answer: Rotate with a mat2

```glsl
float c = cos(time), s = sin(time);
mat2 r = mat2(c, s, -s, c);
vec2 p = r * (vertexPosition.xy - center) + center;
```

- GLSL matrices are column-major: `mat2(a, b, c, d)` fills the first column
  (a, b), then the second (c, d). `mat2(c, s, -s, c)` is the usual rotation
  matrix [c -s; s c].
- It turns around the origin: subtract the center, rotate, add it back.
- With y pointing down (raylib 2D), a positive angle looks clockwise.

**Remember:** `mat2(c, s, -s, c)` is column-major rotation; move to the origin first.
