nix store prefetch-file --json "file://$PWD/release.tar.gz" | sed 's/.*"hash":"\([^"]*\)".*/\1/' > out.txt
