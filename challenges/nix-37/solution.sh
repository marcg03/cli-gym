nix flake archive --json ./app | jq -r .inputs.helpers.path > out.txt
