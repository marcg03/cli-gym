nix build -f pkgs.nix app --dry-run 2>&1 | sed -n '/will be built/,/will be fetched/p' |
  grep '\.drv$' | sed 's|.*/[a-z0-9]*-||; s|\.drv$||' > out.txt
