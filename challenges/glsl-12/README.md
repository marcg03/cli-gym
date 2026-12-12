# Answer: Sample a texture

```glsl
in vec2 fragTexCoord;
uniform sampler2D texture0;
...
finalColor = texture(texture0, fragTexCoord);
```

- A texture is a `uniform sampler2D`; the program binds the picture to it.
  raylib calls it `texture0`.
- Values passed from the vertex shader come in as `in` variables. raylib's
  vertex shader sends `fragTexCoord` (and `fragColor`).
- `texture(sampler, coord)` reads the color at coord, from (0, 0) to (1, 1)
  across the picture.

**Remember:** `in vec2 fragTexCoord; uniform sampler2D texture0;` then `texture(texture0, fragTexCoord)`.
