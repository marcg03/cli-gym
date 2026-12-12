# Answer: Orbit with a matrix

```c
Vector3 pos = Vector3Transform((Vector3){ 3, 0, 0 }, MatrixRotateY(GetTime() * 2 * PI / 4));
```

- `MatrixRotateX/Y/Z(radians)`, `MatrixTranslate(x, y, z)`, `MatrixScale`;
  `Vector3Transform(v, m)` applies one to a point.
- Combine with `MatrixMultiply(a, b)`: in raylib, `a` is applied first
  (scale, then rotate, then translate: `MatrixMultiply(MatrixMultiply(S, R), T)`).

**Remember:** `Vector3Transform(point, MatrixRotateY(rad))`; `MatrixMultiply(first, then)`.
