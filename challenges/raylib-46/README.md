# Answer: Use an orthographic camera

```c
Camera3D camera = { ..., .fovy = 8, .projection = CAMERA_ORTHOGRAPHIC };
```

- Orthographic: no perspective, parallel lines stay parallel and far things
  aren't smaller (CAD, isometric games, 2.5D).
- `fovy` changes meaning: in perspective it is the vertical angle in
  degrees; in orthographic it is the view's height in world units.

**Remember:** `CAMERA_ORTHOGRAPHIC` makes `fovy` the height in world units.
