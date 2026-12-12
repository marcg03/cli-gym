# Answer: Use integer bit operations

```glsl
ivec2 cell = ivec2(gl_FragCoord.xy) / 32;
finalColor = vec4(vec3((cell.x ^ cell.y) & 1), 1.0);
```

- GLSL 330 has real integers: `/` truncates, and `%`, `&`, `|`, `^`, `~`,
  `<<`, `>>` work on `int`, `uint` and their vectors.
- `vec3(int)` converts; mixing `int` and `float` in one operation needs a
  cast in ES, while 330 converts `int` to `float` implicitly.
- GLSL ES 1.00 has none of these operators: there, `mod(floor(...), 2.0)`.

**Remember:** 330 has `%` `&` `^` `<<` on ints; WebGL 1 has none.
