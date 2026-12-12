`nix-instantiate --eval --strict eval.nix` fails: the platform is not set.
`facter.json` is this machine's nixos-facter report. Make `configuration.nix`
use it, without setting the platform by hand.
