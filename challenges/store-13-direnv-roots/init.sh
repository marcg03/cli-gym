for p in old/api old/site proj; do
  mkdir -p $p/.direnv
  s=$(nix-build pkgs.nix -A shell-$(basename $p) --no-out-link 2>/dev/null)
  nix-store --add-root $p/.direnv/flake-profile -r "$s" >/dev/null
  echo 'use flake' > $p/.envrc
done
nix-collect-garbage >/dev/null 2>&1
