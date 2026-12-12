`lib/libgeo.so` is built. Build `app` from `main.c` linked against it, so `app` finds
the library with no `LD_LIBRARY_PATH`, even after the whole folder is moved.
