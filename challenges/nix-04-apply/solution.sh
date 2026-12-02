nix eval -f config.nix --apply 'c: builtins.length (builtins.attrNames c)' > out.txt 2>/dev/null
