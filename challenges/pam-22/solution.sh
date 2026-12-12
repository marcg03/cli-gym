sed -i 's|  system.stateVersion|  security.pam.loginLimits = [ { domain = "alice"; type = "soft"; item = "nofile"; value = "4096"; } ];\n&|' configuration.nix
