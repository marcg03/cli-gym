`nix eval --raw ./site#page` fails: `page.html` does not exist, yet it's right
there in `site`. Fix it so the command prints the page, without editing
flake.nix.

