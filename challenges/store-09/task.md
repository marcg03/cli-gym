`tools` from `pkgs.nix` is in the store, but nothing keeps it there: the next GC
deletes it. Make `roots/tools` a GC root for it, without building it again.
