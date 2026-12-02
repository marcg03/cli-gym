# Run: nix-instantiate --eval --strict eval.nix
let
  pkgs = import <nixpkgs> { overlays = [ (import ./overlay.nix) ]; };
  uses = tool: pkgs.lib.hasInfix tool pkgs.pass.wrapperPathPrefix;
in
{
  wl-clipboard = uses "wl-clipboard";
  xclip = uses "xclip";
}
