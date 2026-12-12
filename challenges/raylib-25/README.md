# Answer: Animate a sprite sheet

```c
int frame = (int)(GetTime() * 8) % 4;
DrawTextureRec(walk, (Rectangle){ frame * 64, 0, 64, 64 }, (Vector2){ 168, 118 }, WHITE);
```

- `DrawTextureRec(texture, source, position, tint)` draws only the `source`
  part of the texture.
- Frame = time times frames per second, modulo the frame count.
- To scale or rotate a frame: `DrawTexturePro(texture, source, dest, origin, rotation, tint)`.

**Remember:** sprite frame = `DrawTextureRec(sheet, (Rectangle){ f * w, 0, w, h }, pos, WHITE)`.
