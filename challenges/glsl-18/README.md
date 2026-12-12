# Answer: WebGL 1: write floats as floats

```glsl
float strength = 1.0;
```

- GLSL ES never converts an `int` to a `float` on its own: `float x = 1;`
  and `2 * someFloat` are errors ("cannot convert from const int").
- Desktop 330 converts silently, so desktop code often has bare integers.
- Write `1.0`, or convert explicitly: `float(i)`.

**Remember:** in GLSL ES every float literal has a dot: `1.0`, not `1`.
