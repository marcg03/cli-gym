# Answer: Reorder components

```glsl
finalColor = color.bgra;
```

- A swizzle picks components by name, in any order and any number:
  `color.bgra`, `color.rgb`, `uv.yx`, `color.rrr`.
- The names come in sets that mean the same slots: `xyzw`, `rgba`, `stpq`.
  Don't mix sets in one swizzle (`color.rgz` is an error).
- A swizzle also works on the left: `color.rg = vec2(1.0);`.

**Remember:** `v.bgra`: name the components in the order you want.
