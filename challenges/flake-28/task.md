`nix build ./site#games.chess` works, but `nix search ./site chess` finds
nothing. Fix site/flake.nix so the search finds it as `games.chess`, with the
build still working.
