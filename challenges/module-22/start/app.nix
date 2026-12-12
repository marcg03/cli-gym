{ lib, ... }:
{
  options.app.message = lib.mkOption { type = lib.types.str; default = "hello"; };
}
