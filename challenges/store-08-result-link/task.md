You just ran a garbage collection, but `big-game` from `pkgs.nix` (2 MiB) is
still in the store. You don't need it any more: get it out of the store, and
keep `proj/result` working.
