# Run: nix eval --impure --file eval.nix
let t = import ./answer.nix; in { inherit (t) name; inputs = map (p: p.pname) t.buildInputs; }
