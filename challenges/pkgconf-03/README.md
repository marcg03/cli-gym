# Answer: Write a pkg-config file

```
prefix=/root/deps
libdir=${prefix}/lib
includedir=${prefix}/include

Name: geo
Description: Area of rectangles
Version: 1.2
Cflags: -I${includedir} -DGEO_STATIC
Libs: -L${libdir} -lgeo
```

- `Name`, `Description`, `Version` are required. `Requires:` names other
  .pc packages users also need; `Requires.private:`/`Libs.private:` only
  for static linking (`pkg-config --static`). Build systems usually
  generate it from a `geo.pc.in` template.

**Remember:** `.pc` = variables + Name/Description/Version/Cflags/Libs.
