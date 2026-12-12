nix eval --raw .#lib.greet --apply "f: f \"$(cat name.txt)\"" > out.txt 2>/dev/null
