# Answer: Tile a texture

```c
SetTextureWrap(checker, TEXTURE_WRAP_REPEAT);
DrawTextureRec(checker, (Rectangle){ 0, 0, 3 * 128, 2 * 96 }, (Vector2){ 8, 54 }, WHITE);
```

- A source rectangle bigger than the texture means UVs past 1.0; the wrap
  mode decides what they show.
- `TEXTURE_WRAP_REPEAT` tiles (raylib's default), `TEXTURE_WRAP_CLAMP`
  stretches the edge pixels, `TEXTURE_WRAP_MIRROR_REPEAT` flips every other tile.
- WebGL 1 repeats only power-of-two textures.

**Remember:** tile = source rect bigger than the texture + `SetTextureWrap(tex, TEXTURE_WRAP_REPEAT)`.
