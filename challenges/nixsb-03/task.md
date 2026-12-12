`nix build -f build.nix` fails because its builder reads `/srv/gym.conf` from
outside the store. Without changing `build.nix` or Nix's settings files, build
it once with the sandbox turned off.
