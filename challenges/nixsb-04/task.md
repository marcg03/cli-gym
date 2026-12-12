`build.nix` reads `/srv/gym.conf` from outside the store. Mark that derivation
alone as allowed to build outside the sandbox, then build it with a sandbox
setting that honours that mark (on the command line, not in `nix.conf`).
