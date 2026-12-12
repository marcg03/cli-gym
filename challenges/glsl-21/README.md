# Answer: Index an array

```glsl
const vec3 colors[3] = vec3[3](vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 0.0, 1.0));
finalColor = vec4(colors[int(uv.x * 3.0)], 1.0);
```

- Array constructor: `type[n](a, b, c)`; the size can be left out on
  both sides: `vec3 c[] = vec3[](...)`. `colors.length()` gives the size.
- The index is an `int`; out of range is undefined.
- GLSL ES 1.00 has no array constructors: declare, then assign each element.

**Remember:** `vec3 c[3] = vec3[3](a, b, c);` and index with an `int`.
