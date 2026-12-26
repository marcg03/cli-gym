`nix run ./app` says that its library `tinyfx` holds at most 4096 particles. You
look it up in `tinyfx-src/include/tinyfx.h`, the library's released source at the
very same version, and there it says 256. A file in the nixpkgs that `app` uses
makes the difference. Save that file's name, without its folder, to `out.txt`.
