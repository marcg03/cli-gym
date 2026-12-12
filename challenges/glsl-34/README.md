# Answer: Wave a mesh

```glsl
vec3 p = vertexPosition;
p.y += 0.3 * sin(3.0 * p.x + 2.0 * time);
gl_Position = mvp * vec4(p, 1.0);
```

- A vertex shader can only move the vertices that exist: the wave needs a
  subdivided mesh (here 48x48), a plain quad would just tilt.
- Inputs are read-only: copy `vertexPosition` into a variable to change it.
- The normals don't follow: lighting a displaced mesh needs new normals.

**Remember:** copy the position, displace it, then `mvp *`; needs enough vertices.
