# Answer: Show a render texture the right way up

```c
DrawTextureRec(target.texture, (Rectangle){ 0, 0, target.texture.width, -target.texture.height },
               (Vector2){ 0, 0 }, WHITE);
```

- OpenGL stores textures bottom row first, so a render texture is upside
  down. A negative source height flips it back.
- `LoadRenderTexture(w, h)`, draw between `BeginTextureMode(target)` and
  `EndTextureMode()` (outside `BeginDrawing`), show `target.texture`,
  `UnloadRenderTexture(target)`.

**Remember:** render textures are flipped: source height `-target.texture.height`.
