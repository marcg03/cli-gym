`fonts-a` and `fonts-b` from `pkgs.nix` hold identical files, stored twice.
Make the store keep a single copy, without deleting either package.
