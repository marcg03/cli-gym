rm -rf old/api/.direnv old/site/.direnv
nix store gc >/dev/null 2>&1
