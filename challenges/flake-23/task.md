`nix build ./site#games.chess` works, but `nix flake check ./site` fails. Fix
site/flake.nix so the check passes without warnings.

`games.chess` and `games.go` must still build under those names, and
`nix flake show ./site` must still list `hello`.
