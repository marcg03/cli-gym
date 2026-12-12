{ lib, config, ... }:
{
  options.issue = lib.mkOption { type = lib.types.str; };
  config.issue = "${config.motd} (tty)";
}
