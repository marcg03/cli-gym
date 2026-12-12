# Answer: Let raylib move the camera

```c
UpdateCamera(&camera, CAMERA_ORBITAL);   // every frame, before drawing
```

- `UpdateCamera(&camera, mode)` moves the camera for one frame: pass a
  pointer, call it every frame.
- Modes: `CAMERA_ORBITAL` (circles the target), `CAMERA_FREE` (fly with
  keys and mouse), `CAMERA_FIRST_PERSON`, `CAMERA_THIRD_PERSON`,
  `CAMERA_CUSTOM` (does nothing). First person wants `DisableCursor()`.
- `UpdateCameraPro(&camera, movement, rotation, zoom)` drives it yourself.

**Remember:** `UpdateCamera(&camera, CAMERA_ORBITAL)` every frame.
