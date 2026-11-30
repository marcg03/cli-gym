# Answer: Use your own color

```c
ClearBackground((Color){ 30, 144, 255, 255 });
```

- A `Color` is four bytes, red, green, blue and alpha, from 0 to 255. Alpha
  255 is fully opaque.
- `(Color){ ... }` is a C compound literal: a struct value made on the spot.
  `RED` and the other named colors are defined the same way in raylib.h.
- Shaders count from 0.0 to 1.0, raylib colors from 0 to 255.

**Remember:** `(Color){ r, g, b, a }`, each 0 to 255.
