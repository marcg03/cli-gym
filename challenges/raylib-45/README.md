# Answer: Zoom toward the mouse

```c
float wheel = GetMouseWheelMove();
if (wheel != 0) {
    Vector2 mouse = GetMousePosition();
    camera.target = GetScreenToWorld2D(mouse, camera);  // world point under the mouse
    camera.offset = mouse;                              // keep it under the mouse
    camera.zoom = Clamp(camera.zoom * (1 + 0.2f * wheel), 0.25f, 8);
}
```

- `zoom` scales around `offset`. To zoom toward the mouse, first make the
  world point under it the camera's `target` and the mouse its `offset`,
  then change `zoom`.
- Multiply the zoom rather than adding, so each notch feels the same at any
  level. `GetMouseWheelMove()` is notches since the last frame (+ = up).

**Remember:** zoom at mouse: `target = GetScreenToWorld2D(mouse, cam)`, `offset = mouse`, then scale `zoom`.
