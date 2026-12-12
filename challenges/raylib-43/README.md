# Answer: Give vertices texture coordinates

```c
rlTexCoord2f(0, 0); rlVertex2f(100, 50);    // top left
rlTexCoord2f(0, 1); rlVertex2f(100, 250);   // bottom left
rlTexCoord2f(1, 1); rlVertex2f(300, 250);   // bottom right
rlTexCoord2f(1, 0); rlVertex2f(300, 50);    // top right
```

- A texture coordinate goes before its vertex, like the color: rlgl
  remembers the last one set.
- raylib loads images top row first, so (0, 0) is the picture's top left.
  In plain OpenGL with a bottom-up image, v = 0 is the bottom.
- In a `Mesh`, the same pairs go in `mesh.texcoords` (2 floats per vertex),
  before `UploadMesh`.

**Remember:** `rlTexCoord2f(u, v)` before each `rlVertex`; raylib's (0, 0) is the image's top left.
