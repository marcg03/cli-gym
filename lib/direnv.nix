# direnv plus nix-direnv, for the direnv drills. Like home-manager's
# programs.direnv.nix-direnv.enable, a drill's init.sh loads nix-direnv from
# ~/.config/direnv/lib, with the path this join gives it:
#   mkdir -p .config/direnv/lib
#   echo "source $(readlink -f "$(dirname "$(command -v direnv)")/../share/nix-direnv/direnvrc")" \
#     > .config/direnv/lib/hm-nix-direnv.sh
# Add it with tools = p: [ (import ../../lib/direnv.nix p) (import ../../lib/nix.nix p) ].
pkgs: pkgs.symlinkJoin { name = "gym-direnv"; paths = [ pkgs.direnv pkgs.nix-direnv ]; }
