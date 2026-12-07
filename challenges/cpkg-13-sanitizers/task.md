Write the build in `default.nix` so `result/bin/fill` is compiled from
`fill.c` with AddressSanitizer and UndefinedBehaviorSanitizer, frame
pointers, `-g -O1` and its symbols kept, so ASan reports name the line.
Build it.

