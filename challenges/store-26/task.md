`app` from `old.nix` and `app` from `pkgs.nix` have different store paths, so
app is built again. Save the name of the dependency whose recipe changed (as in
its store path, such as zlib-1.3) to `out.txt`.

