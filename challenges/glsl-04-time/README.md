# Answer: Animate with time

```glsl
uniform float time;
...
finalColor = vec4(abs(sin(time)), 0.0, 0.0, 1.0);
```

- A `uniform` is a value the program sets for the whole draw, the same for
  every pixel. Here the program sets `time` before each frame.
- `sin(time)` swings between -1.0 and 1.0 once every 2 pi seconds; `abs`
  folds it into 0.0 to 1.0. `0.5 + 0.5 * sin(time)` is the other usual way.
- Animation in a shader is just a picture that depends on `time`.

**Remember:** animate with a `uniform float time`, and keep colors in 0.0 to 1.0.
