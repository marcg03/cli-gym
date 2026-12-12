cat > ssh.nix <<'EOF'
{ lib, config, ... }:
let cfg = config.ssh; in
{
  options.ssh = {
    port = lib.mkOption { type = lib.types.port; default = 22; };
    passwordLogin = lib.mkOption { type = lib.types.bool; default = false; };
  };
  config.assertions = [ {
    assertion = !cfg.passwordLogin || cfg.port != 22;
    message = "ssh: no password login on port 22";
  } ];
}
EOF
