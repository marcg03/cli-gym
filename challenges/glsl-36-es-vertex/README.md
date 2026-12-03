# Answer: WebGL 1: write a vertex shader

```glsl
attribute vec3 vertexPosition;
varying vec4 fragColor;
```

- GLSL ES 1.00 vertex inputs are `attribute`, outputs to the fragment
  shader `varying`; there is no `in`/`out` at all.
- Vertex shaders need no `precision` line: they default to `highp`.
- 330 and ES 300: `in` (or `layout(location = n) in`) and `out`.

**Remember:** WebGL 1 vertex shader: `attribute` in, `varying` out, writes `gl_Position`.
