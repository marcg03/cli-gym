# Answer: Draw through a shader

```c
Shader shader = LoadShader(0, "shader.frag");
...
BeginShaderMode(shader);
DrawRectangle(100, 100, 200, 100, RED);
EndShaderMode();
...
UnloadShader(shader);
```

- `LoadShader(vsFileName, fsFileName)`: 0 (NULL) for either one keeps
  raylib's default, so `LoadShader(0, "x.frag")` replaces only the fragment
  shader. Load it after `InitWindow`.
- What is drawn between `BeginShaderMode` and `EndShaderMode` goes through it.
- Set a uniform with `SetShaderValue(shader, GetShaderLocation(shader, "time"),
  &time, SHADER_UNIFORM_FLOAT)`.

**Remember:** `LoadShader(0, "file.frag")`, then `BeginShaderMode` / `EndShaderMode`.
