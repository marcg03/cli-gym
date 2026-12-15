`sums` was built with optimization and crashed in `checksum`, leaving `core`.
gdb shows `i = <optimized out>`. Save the value `i` had when it crashed (how
many elements it had already added) to `out.txt`.
