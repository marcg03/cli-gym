`src` has C files and no Makefile. In `default.nix`, write the phases that
compile `main.c` and `util.c` into a program `calc` with the stdenv's C
compiler and install it to `bin/` of the output. Build it.

