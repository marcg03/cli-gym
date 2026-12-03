# Answer: See the UVs as colors

```glsl
finalColor = vec4(fragTexCoord, 0.0, 1.0);
```

- The classic debug view: black where uv = (0, 0), red where u = 1, green
  where v = 1, yellow at (1, 1). It shows at a glance where the texture's
  corners land and if it is flipped.
- Here (0, 0) is the top left: raylib's textures start with the image's top row.

**Remember:** debug UVs with `vec4(uv, 0.0, 1.0)`: red = u, green = v.
