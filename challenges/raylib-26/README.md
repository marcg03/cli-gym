# Answer: Make a texture from an image

```c
Image image = GenImageChecked(200, 200, 25, 25, RED, BLUE);
Texture2D board = LoadTextureFromImage(image);
UnloadImage(image);
```

- `Image` lives in RAM (CPU): `Image*` functions edit it (`ImageResize`,
  `ImageFlipVertical`, `ImageDraw...`); `LoadImage` reads a file.
- `Texture2D` lives on the GPU and is what you draw. `LoadTextureFromImage`
  uploads; after that the image can go (`UnloadImage`).
- `LoadImageFromTexture` downloads back, slowly.

**Remember:** Image = CPU, editable; Texture = GPU, drawable; `LoadTextureFromImage` then `UnloadImage`.
