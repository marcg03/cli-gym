`enabled.sh` needs `jq`, which isn't installed. Make the script fetch it
from `<nixpkgs>` with the classic `nix-shell`, through its shebang, so
`./enabled.sh` just works. Keep it a bash script.
