# Run: nix eval --impure --file eval.nix
let a = import ./answer.nix; in { inherit (a) host port url; }
