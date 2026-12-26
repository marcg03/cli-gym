To read the code of the library `tinyfx` that `app/` links, someone ran
`nix build --inputs-from ./app nixpkgs#tinyfx.src`. That is the source of
tinyfx 1.4, but `nix run ./app` says it uses 1.5. Get the released source of the
tinyfx that `app` really links into the store, and save its store path to
`out.txt`.
