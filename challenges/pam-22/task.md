In `configuration.nix`, give `alice` a soft limit of 4096 open files in
every PAM service: `login`, `su`, `sudo` and the rest.

(The gym checks this by evaluating `configuration.nix`. Nothing is built or
activated here, so there is no `nixos-rebuild` to run. `nix-instantiate --eval
--strict eval.nix` shows what the check sees.)
