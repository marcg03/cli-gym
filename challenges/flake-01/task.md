`nix eval .#libs` shows that `tool` brings its own, older `lib`. In `flake.nix`
(not in `tool/`), make `tool` use your `lib` instead.
