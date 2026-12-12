`configuration.nix` limits the journal to 500M, but no longer evaluates. Make it
evaluate with the same limit.

(The gym checks this by evaluating `configuration.nix`. Nothing is built or
activated here.)
