`eval.nix` imports every module in `upstream/`, and `upstream/motd.nix` is
not what you want. In `host.nix`, use your own `my-motd.nix` instead, without
editing anything in upstream/ or eval.nix.

