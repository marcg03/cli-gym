# Answer: A library and a program with CMake

```cmake
cmake_minimum_required(VERSION 3.20)
project(app C)
add_library(geo src/geo.c)
target_include_directories(geo PUBLIC include)
add_executable(app app.c)
target_link_libraries(app PRIVATE geo)
```

- Usage requirements: `PUBLIC` applies to geo and to whatever links it,
  `PRIVATE` to geo only, `INTERFACE` to users only. So app gets
  `-Iinclude` from linking geo, never by hand.
- `add_library` is static unless `SHARED` or `-DBUILD_SHARED_LIBS=ON`.

**Remember:** `target_include_directories(lib PUBLIC ...)` + `target_link_libraries`.
