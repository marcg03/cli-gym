`lib2.nix` and `app.nix` are package functions, and app needs lib2, which
nixpkgs doesn't have. Write `answer.nix`: a package set with `lib2` and `app`,
where callPackage fills in lib2 for app, and everything else from nixpkgs
(`import <nixpkgs> { }`).

