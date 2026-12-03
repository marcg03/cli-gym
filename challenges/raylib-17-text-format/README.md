# Answer: Show a number with TextFormat

```c
DrawText(TextFormat("Time: %.1f", GetTime()), 20, 20, 20, DARKGRAY);
```

- `TextFormat` is printf into a string raylib owns: nothing to free.
- It cycles through a few static buffers (4 by default), so its result is
  only good until a few more calls: copy it (`TextCopy`) to keep it.
- `GetTime()` returns a double: seconds since `InitWindow`.

**Remember:** `DrawText(TextFormat("...%d...", n), x, y, size, color)`; don't keep the pointer.
