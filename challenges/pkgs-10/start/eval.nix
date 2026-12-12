# Run: nix eval --impure --file eval.nix
let s = import ./answer.nix; in { inherit (s.app) name; inputs = map (p: p.pname) s.app.buildInputs; }
