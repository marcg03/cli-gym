inputs:
let
  inherit (inputs) disko sops impermanence;
in
{
  modules = [ disko.module sops.module ];
}
