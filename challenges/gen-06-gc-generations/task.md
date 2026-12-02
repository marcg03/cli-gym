`system` in this folder is a profile with four generations. (On NixOS,
your system profile is /nix/var/nix/profiles/system.)

`nix-collect-garbage` leaves firefox 119 and 120 in the store, but the current
generation uses firefox 121. Free them; the current generation must keep working.

