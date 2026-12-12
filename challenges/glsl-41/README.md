# Answer: Color the back of a face

```glsl
finalColor = gl_FrontFacing ? vec4(1.0, 0.0, 0.0, 1.0) : vec4(0.0, 0.0, 1.0, 1.0);
```

- `gl_FrontFacing` (fragment shader, `bool`) is true when the triangle's
  vertices appear counterclockwise on screen: its front.
- Back faces only reach the fragment shader when culling is off
  (`rlDisableBackfaceCulling()`; raylib culls them by default).
- Uses: two-sided leaves and paper, flipping the normal for back-face lighting.

**Remember:** `gl_FrontFacing`: true for counterclockwise (front) triangles.
