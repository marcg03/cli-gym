In `configuration.nix`, let only members of the group `wheel` use `su`.

(The gym checks this by evaluating `configuration.nix`. Nothing is built or
activated here, so there is no `nixos-rebuild` to run. `nix-instantiate --eval
--strict eval.nix` shows what the check sees.)
