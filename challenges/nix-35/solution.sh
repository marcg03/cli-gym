# The self-tests keep their store in another folder; in the gym it is /nix/store.
root=${GYM_NIX_ROOT:-${TMPDIR:-/tmp}/nix-root}
nix build --inputs-from ./app nixpkgs#tinyfx.src -o released
nix build --inputs-from ./app --impure -o built --expr '
  with (builtins.getFlake "nixpkgs").legacyPackages.x86_64-linux;
  srcOnly tinyfx'
diff -rq "$root$(readlink released)" "$root$(readlink built)" | sed 's|.*-source/\(.*\) differ|\1|' > changed.txt || true
