`banner.sh` needs `cowsay`, which isn't installed. Make the script itself
get it from the registry's nixpkgs with the `nix` command, through its
shebang, so that `./banner.sh` just works. Keep it a bash script.
