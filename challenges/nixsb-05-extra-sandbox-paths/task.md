`build.nix` reads `/srv/gym.conf` from outside the store. Without changing
`build.nix` or turning the sandbox off, build it once with that file made
visible inside the sandbox at the same path.
