`result/bin/pretty` (a shell script) fails with `jq: command not found` unless
jq happens to be installed. Make the package run it with nixpkgs' jq on its
PATH, without editing the script.

