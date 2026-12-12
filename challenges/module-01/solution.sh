sed -i 's|  # Declare the option here.|  options.greeting = lib.mkOption { type = lib.types.str; };|' greeting.nix
