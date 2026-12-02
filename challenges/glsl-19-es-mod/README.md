# Answer: WebGL 1: no % operator

```glsl
float column = floor(gl_FragCoord.x / resolution.x * 8.0);
float on = mod(column, 2.0) == 0.0 ? 1.0 : 0.0;
```

- GLSL ES 1.00 has no `%` and no bitwise operators (`&`, `|`, `^`, `<<`):
  they are reserved. Integers there are only for counting.
- `mod(x, y)` on floats does the job; `floor` keeps whole numbers.
- 330 and ES 300 have `%` and bitwise operators on `int`.

**Remember:** WebGL 1 has no `%`: use `mod(float, float)`.
