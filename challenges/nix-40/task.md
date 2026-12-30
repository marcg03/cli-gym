The project in `app/` links the library `tinyfx`. Its release notes take the
library's version from `app/version.nix`, and they are wrong:

    nix eval --raw -f app/version.nix                           1.6
    nix eval --raw --inputs-from ./app nixpkgs#tinyfx.version   1.4

`app` really links 1.4, the version its `flake.lock` pins. Find out where 1.6
comes from, and fix `app/version.nix` so that the first command, typed as it is,
prints the version `app` links. It must stay right when `flake.lock` is updated,
so don't write the version, or a path in the store, into the file.
