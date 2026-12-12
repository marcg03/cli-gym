# Answer: WebGL 1: receive a varying

```glsl
varying vec2 fragTexCoord;
```

- In GLSL ES 1.00, what the vertex shader passes on is a `varying`, in both
  shaders: the vertex shader writes it, the fragment shader reads it.
- The vertex shader's own inputs are `attribute`s there; 330 calls them `in`.
- 330 and ES 300: `out` in the vertex shader, `in` in the fragment shader.

**Remember:** WebGL 1: `attribute` in, `varying` between; 330: `in` and `out`.
