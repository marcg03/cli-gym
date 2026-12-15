`walk` crashed and left `core`. Only `xxd` and the base tools are here: no gdb,
no readelf. Find the instruction pointer at the crash in the raw bytes, and save
it in hex (like `0x5555555551a4`) to `out.txt`.
