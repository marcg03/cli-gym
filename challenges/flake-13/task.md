`nix run ./site#tool` fails: it looks for `bin/tool`, but the package's
program is `bin/tool-cli`. Fix the package in site/flake.nix so `nix run`
finds it, without adding an app.

