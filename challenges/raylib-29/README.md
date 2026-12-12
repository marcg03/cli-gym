# Answer: Look at a cube in 3D

```c
Camera3D camera = { .position = { 4, 4, 4 }, .target = { 0, 0, 0 }, .up = { 0, 1, 0 },
                    .fovy = 45, .projection = CAMERA_PERSPECTIVE };
BeginMode3D(camera);
DrawCube((Vector3){ 0, 0, 0 }, 2, 2, 2, RED);
DrawGrid(10, 1);
EndMode3D();
```

- Five fields: position, target, up, fovy (vertical field of view in
  degrees; for `CAMERA_ORTHOGRAPHIC` it is the view's height), projection.
- `up = {0, 0, 0}` breaks the view: set it to `{0, 1, 0}`.
- `UpdateCamera(&camera, CAMERA_ORBITAL)` moves it for you.

**Remember:** `Camera3D` position, target, up {0,1,0}, fovy 45, `CAMERA_PERSPECTIVE`; draw in `BeginMode3D`.
