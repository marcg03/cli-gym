sed -i 's|# Declare app.package here.|options.app.package = lib.mkPackageOption pkgs "hello" { };|' app.nix
