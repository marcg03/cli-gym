cat > git.nix <<'NIX'
{ lib, config, ... }:
{
  options.gitUser = lib.mkOption {
    type = lib.types.str;
  };

  config = {
    gitUser = "marcg";
    gitConfig = "[user]\n  name = ${config.gitUser}\n";
  };
}
NIX
