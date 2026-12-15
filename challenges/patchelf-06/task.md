`lib/libgeo.so` was built without a version name, so programs linked against it
ask for `libgeo.so` itself. Give the library the name `libgeo.so.1`, then
relink `app` from `main.c` against it, so that `app` asks for `libgeo.so.1`
and still runs.
