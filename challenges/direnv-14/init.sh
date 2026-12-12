# nix-direnv, loaded the way home-manager's programs.direnv.nix-direnv does.
mkdir -p .config/direnv/lib
echo "source $(readlink -f "$(dirname "$(command -v direnv)")/../share/nix-direnv/direnvrc")" \
  > .config/direnv/lib/hm-nix-direnv.sh
