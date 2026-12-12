{ lib, config, ... }:
{
  options.gitUser = lib.mkOption {
    type = lib.types.str;
  };

  gitUser = "marcg";
  gitConfig = "[user]\n  name = ${config.gitUser}\n";
}
