# Answer: Animate with time

```glsl
uniform float time;
...
finalColor = vec4(abs(sin(time)), 0.0, 0.0, 1.0);
```

- The shader only sees `time` once it declares it, at the top:
  `uniform float time;`. A `uniform` is a value the program sets for the whole
  draw, the same for every pixel; here it sets `time` before each frame.
- Without the declaration, the error is "undeclared identifier".
- `sin(time)` swings between -1.0 and 1.0 once every 2 pi seconds; `abs`
  folds it into 0.0 to 1.0. `0.5 + 0.5 * sin(time)` is the other usual way.
- Animation in a shader is just a picture that depends on `time`.

**Remember:** declare `uniform float time;`, then use it, and keep colors in 0.0 to 1.0.
