# Answer: Move a shape in the vertex shader

```glsl
uniform float time;
...
vec3 p = vertexPosition + vec3(100.0 * sin(time), 0.0, 0.0);
gl_Position = mvp * vec4(p, 1.0);
```

- Change the position before `mvp`: in 2D raylib the units are still
  pixels there (model space).
- The GPU moves every vertex, the CPU sends one float a frame: cheap smooth
  motion for many objects (grass, flags, particles).
- Uniforms are shared by both stages: declare `time` in each one that uses it.

**Remember:** offset `vertexPosition` before `mvp *`; animate with a `time` uniform.
