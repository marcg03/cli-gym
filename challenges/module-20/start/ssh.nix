{ lib, config, ... }:
let cfg = config.ssh; in
{
  options.ssh = {
    port = lib.mkOption { type = lib.types.port; default = 22; };
    passwordLogin = lib.mkOption { type = lib.types.bool; default = false; };
  };
  # Add the assertion here.
}
