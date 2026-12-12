# Run: nix eval --impure --file eval.nix
let t = import ./answer.nix; in { inherit (t) name url; }
