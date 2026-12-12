nix eval --raw --impure --expr '(import <nixpkgs> { }).hello.version' > out.txt
