The lighthouse must not list itself. In `nebula.nix`, make `lighthouses` the
list only when `isLighthouse` is false, and `[ ]` otherwise, with `lib.optionals`.
