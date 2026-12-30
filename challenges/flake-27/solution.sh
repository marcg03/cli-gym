nix flake check --no-build --all-systems ./site 2>&1 |
  grep -o "derivation 'packages\.aarch64-linux\.[a-z]*'" | head -n 1 | sed "s/.*\.//; s/'//" > out.txt
