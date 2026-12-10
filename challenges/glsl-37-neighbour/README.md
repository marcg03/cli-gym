# Answer: Read a neighbour texel

```glsl
ivec2 size = textureSize(texture0, 0);
ivec2 p = (ivec2(gl_FragCoord.xy) + offset + size) % size;
return texelFetch(texture0, p, 0).r;
```

- `ivec2(gl_FragCoord.xy)` is the texel this fragment writes: when the
  target is as big as the grid, fragment and texel line up one to one.
- `texelFetch` reads an exact texel by integer coordinates, with no
  filtering, so neighbours never blur together.
- `+ size` before `% size` keeps -1 positive, so the grid wraps into a torus.

**Remember:** neighbour = `texelFetch(tex, (ivec2(gl_FragCoord.xy) + offset + size) % size, 0)`.
