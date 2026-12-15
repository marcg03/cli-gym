`walk` crashed and left `core`, then `walk` was deleted. `debug/` holds debug
files laid out by build ID, for several programs. Only `xxd` and the base tools
are here: no gdb, no readelf, no nm. From the raw bytes alone, save the name of
the function `walk` crashed in to `out.txt`.
