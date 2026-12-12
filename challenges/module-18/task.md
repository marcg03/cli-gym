Declare `app.settings` in `app.nix` so a host can set any JSON value under it
(any keys, nested), with `port` declared as a port number that defaults to
8080. Use the type of `pkgs.formats.json { }`.

