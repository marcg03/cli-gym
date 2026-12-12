{ lib, ... }:
{
  options.editor = lib.mkOption {
    type = lib.types.str;
    description = "The default editor of this host.";
  };
}
