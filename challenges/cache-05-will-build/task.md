Your nix.conf already uses the binary cache in `cache`, but
`nix-build pkgs.nix -A app` would still build some paths itself. Without
building anything, save the names of the derivations it would build (as in
their store paths, such as zlib-1.3), one per line, to `out.txt`.

