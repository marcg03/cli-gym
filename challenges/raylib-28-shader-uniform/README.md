# Answer: Set a shader uniform

```c
int timeLoc = GetShaderLocation(shader, "time");   // once, after LoadShader
...
float t = GetTime();
SetShaderValue(shader, timeLoc, &t, SHADER_UNIFORM_FLOAT);
```

- Look the location up once; -1 means no such uniform (or the compiler
  removed it as unused).
- `SetShaderValue` takes a pointer and the GLSL type: `SHADER_UNIFORM_FLOAT`,
  `_VEC2`, `_VEC3`, `_VEC4`, `_INT`; `SetShaderValueV` for arrays,
  `SetShaderValueMatrix`, `SetShaderValueTexture`.
- `GetTime` is a double: copy it into a float first.

**Remember:** `GetShaderLocation` once, `SetShaderValue(sh, loc, &value, SHADER_UNIFORM_FLOAT)`.
