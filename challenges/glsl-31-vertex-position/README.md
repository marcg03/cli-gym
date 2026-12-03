# Answer: Place vertices with mvp

```glsl
gl_Position = mvp * vec4(vertexPosition, 1.0);
```

- A vertex shader's one duty is `gl_Position`: the vertex in clip space,
  a `vec4`. Without it every vertex lands nowhere.
- raylib passes `mvp` (projection * view * model) and the position as
  `vec3 vertexPosition`; `1.0` as w makes it a point, so translation applies.
- Matrix times vector, matrix on the left.

**Remember:** `gl_Position = mvp * vec4(vertexPosition, 1.0);`
