`walk` crashed and left `core`, then `walk` was deleted. `debug/` holds debug
files laid out by build ID, for several programs. Only `xxd` and the base tools
are here. From the raw bytes of `core`, save the path of `walk`'s debug file,
relative to `/root` (like `debug/.build-id/ab/cdef...debug`), to `out.txt`.
