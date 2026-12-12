Write `shell.nix` with `pkgs.mkShell`: a shell with everything needed to
build the package of `default.nix` (take its inputs from it, don't list them
again), plus `pkgs.gdb`.

