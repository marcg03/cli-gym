# Answer: WebGL 1: write gl_FragColor

```glsl
gl_FragColor = vec4(1.0, 0.5, 0.0, 1.0);
```

- GLSL ES 1.00 has no `out` variables: the fragment's color goes to the
  built-in `gl_FragColor`. Drop the `out vec4` declaration.
- 330 and `#version 300 es` (WebGL 2) are the other way round: declare
  `out vec4 anyName;` and `gl_FragColor` is gone.

**Remember:** WebGL 1 writes `gl_FragColor`; 330 and ES 300 declare an `out vec4`.
