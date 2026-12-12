In `configuration.nix`, turn on periodic SSD TRIM and automatic Nix store
optimisation, both scheduled at `Sun 03:00`.

(The gym checks this by evaluating `configuration.nix`. Nothing is built or
activated here.)
