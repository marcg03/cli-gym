# Answer: WebGL 1: fill an array

```glsl
float levels[3];
levels[0] = 0.2;
levels[1] = 0.5;
levels[2] = 0.8;
```

- GLSL ES 1.00 has arrays but no array constructors and no initializers:
  "arrayed constructor: not supported for this version". Declare, then
  assign each element.
- Only one-dimensional arrays, and no `const` arrays (they would need an
  initializer). Uniform arrays work: set them from the program.
- 330 and ES 300: `float levels[3] = float[3](0.2, 0.5, 0.8);`.

**Remember:** WebGL 1 arrays: declare, then assign element by element.
