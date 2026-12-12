# Run: nix-instantiate --eval --strict eval.nix
let revision = import ./revision.nix;
in
[
  (revision { rev = "e2a50d0"; })
  (revision { dirtyRev = "e2a50d0-dirty"; })
  (revision { })
]
