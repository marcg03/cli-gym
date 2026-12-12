# Answer: Draw into a render texture

```c
RenderTexture2D canvas = LoadRenderTexture(200, 150);   // after InitWindow, once
...
BeginTextureMode(canvas);      // before BeginDrawing
ClearBackground(SKYBLUE);
... draw ...
EndTextureMode();
BeginDrawing(); ... DrawTextureRec(canvas.texture, ...); EndDrawing();
...
UnloadRenderTexture(canvas);
```

- A render texture is a framebuffer object with a texture attached: drawing
  between `BeginTextureMode` and `EndTextureMode` lands in `canvas.texture`
  instead of the window, with (0, 0) at its own top left.
- Do it outside `BeginDrawing`/`EndDrawing`; it keeps its pixels between
  frames until you clear or overwrite them.

**Remember:** `LoadRenderTexture(w, h)`, `BeginTextureMode(rt)` ... `EndTextureMode()`, show `rt.texture`.
