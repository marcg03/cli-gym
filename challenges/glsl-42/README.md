# Answer: Number the vertices

```glsl
fragColor = vec4(corners[gl_VertexID % 4], 1.0);
```

- `gl_VertexID` (vertex shader, `int`): the index of the vertex being
  processed. With indexed drawing it is the index value, so a quad's 4
  shared corners keep their numbers.
- Handy for geometry with no buffers at all: a full-screen triangle from
  `gl_VertexID` alone. GLSL ES 1.00 lacks it; ES 3.00 has it.

**Remember:** `gl_VertexID` numbers vertices; `gl_InstanceID` numbers instances.
