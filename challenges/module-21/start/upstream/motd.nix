{ lib, ... }:
{
  options.motd = lib.mkOption { type = lib.types.str; };
  config.motd = "Welcome to upstream.";
}
