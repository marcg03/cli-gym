# Answer: Move with the arrow keys

```c
float step = 200 * GetFrameTime();
if (IsKeyDown(KEY_RIGHT)) pos.x += step;
if (IsKeyDown(KEY_LEFT)) pos.x -= step;
if (IsKeyDown(KEY_DOWN)) pos.y += step;
if (IsKeyDown(KEY_UP)) pos.y -= step;
```

- `IsKeyDown` is true on every frame the key is held: for movement.
- `IsKeyPressed` is true only on the frame it goes down: for jumps, menus,
  toggles. `IsKeyReleased` and `IsKeyUp` are the other two.
- Keys are `KEY_A` to `KEY_Z`, `KEY_SPACE`, `KEY_ENTER`, `KEY_UP` and so on.
  y grows downward, so up is minus.

**Remember:** `IsKeyDown(KEY_RIGHT)` while held, `IsKeyPressed` once.
