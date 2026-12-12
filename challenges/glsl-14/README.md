# Answer: WebGL 1: set a precision

```glsl
#version 100

precision mediump float;
```

- A GLSL ES fragment shader has no default precision for `float`; the error
  is "type requires declaration of default precision qualifier".
- `precision mediump float;` right after `#version` sets it for the whole
  shader. `highp` is more exact but not guaranteed in WebGL 1 fragment shaders.
- `#version 300 es` (WebGL 2) needs the same line. Desktop `#version 330`
  ignores precision.

**Remember:** in GLSL ES, `precision mediump float;` after `#version`.
