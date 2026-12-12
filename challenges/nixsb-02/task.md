`nix build -f build.nix` fails: the builder can't read `/srv/gym.conf`, though
the file exists. Fix `build.nix` so the build gets that file's content, with the
sandbox still on.
