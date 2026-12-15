`walk` crashed and left `core`, then `walk` was deleted. `debug/` holds debug
files laid out by build ID, for several programs. There is no gdb here. Save the
path of the debug file for `walk`, relative to `/root` (like
`debug/.build-id/ab/cdef...debug`), to `out.txt`.
