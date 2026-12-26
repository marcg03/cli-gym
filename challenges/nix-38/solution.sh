# The self-tests keep their store in another folder; in the gym it is /nix/store.
root=${GYM_NIX_ROOT:-${TMPDIR:-/tmp}/nix-root}
nix eval --inputs-from ./app --json nixpkgs#tinyfx.patches | tr -d '[]"' | tr , '\n' |
  while read -r p; do if grep -q 4096 "$root$p"; then basename "$p"; fi; done > out.txt
