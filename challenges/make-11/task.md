Changing `geo.h` does not make `make` rebuild anything. Make the `Makefile` track
header dependencies automatically, with dependency files written by gcc.
