# The self-tests keep their store in another folder; in the gym it is /nix/store.
root=${GYM_NIX_ROOT:-${TMPDIR:-/tmp}/nix-root}
tar -xf "$root$(nix build --inputs-from ./app nixpkgs#chime.src --no-link --print-out-paths)"
