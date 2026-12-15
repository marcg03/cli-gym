`walk` is stripped and position-independent. It crashed and left `core`. Save
the crash address as an offset from where `walk` was loaded in memory, in hex
(like `0x1139`), to `out.txt`.
