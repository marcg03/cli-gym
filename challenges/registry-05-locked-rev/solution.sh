nix flake metadata --json 2>/dev/null | jq -r .locks.nodes.helpers.locked.rev > out.txt
