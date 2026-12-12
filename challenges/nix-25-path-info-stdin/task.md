`sh gen-pkgs.sh` prints a package set as a Nix expression, and its packages
are already built. Pipe its output into `nix path-info` and save the store path
of its `zlib` to `out.txt`. Don't save the expression to a file.
