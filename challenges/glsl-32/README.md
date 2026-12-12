# Answer: Pass a value to the fragment shader

```glsl
out float shade;            // shader.vert
...
shade = vertexPosition.x / 400.0;
```

- Vertex `out` and fragment `in` match by name and type; the value is
  interpolated across the triangle, so the square fades from left to right.
- If a fragment `in` has no matching `out`, the program doesn't link
  (raylib logs it and uses its default shader).
- GLSL ES 1.00 declares it `varying float shade;` on both sides.

**Remember:** `out` in the vertex shader, `in` with the same name in the fragment shader.
