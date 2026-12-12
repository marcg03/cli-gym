{ lib, self, ... }:
{
  options.revision = lib.mkOption { type = lib.types.str; };
  config.revision = self.rev or "dirty";
}
