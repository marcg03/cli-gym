# Answer: Set flags before the window

```c
SetConfigFlags(FLAG_MSAA_4X_HINT);
InitWindow(400, 300, "drill");
```

- Config flags describe the window and its OpenGL context, so they only count
  when the window is made: call `SetConfigFlags` before `InitWindow`.
- Flags combine with `|`: `FLAG_MSAA_4X_HINT | FLAG_WINDOW_RESIZABLE | FLAG_VSYNC_HINT`.
- Flags that can change later (resizable, topmost, hidden) also have
  `SetWindowState` / `ClearWindowState`, which work after `InitWindow`.

**Remember:** `SetConfigFlags(...)` goes before `InitWindow`.
