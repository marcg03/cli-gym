`sh gen-pkgs.sh` prints a package set as a Nix expression. Pipe its output
into `nix eval` and save the store path of its `zlib` to `out.txt`, as plain
text. Don't save the expression to a file.
