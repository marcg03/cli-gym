cat > nebula.nix <<'NIX'
{ lib, config, ... }:
{
  config = lib.mkMerge [
    { lighthouses = [ "10.200.0.1" ]; }
    (lib.mkIf config.isLighthouse {
      listenPort = 4242;
      allowedUDPPorts = [ 4242 ];
    })
  ];
}
NIX
