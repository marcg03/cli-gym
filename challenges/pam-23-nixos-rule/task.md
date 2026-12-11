In `configuration.nix`, make `su` run the script `/etc/su-log` once for each
session it opens, through `pam_exec`, without failing su if the script fails.

(The gym checks this by evaluating `configuration.nix`. Nothing is built or
activated here, so there is no `nixos-rebuild` to run. `nix-instantiate --eval
--strict eval.nix` shows what the check sees.)
