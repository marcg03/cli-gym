{ lib, config, ... }:
{
  config.services = lib.mkIf config.monitoring.enable [ "node-exporter" ];
}
