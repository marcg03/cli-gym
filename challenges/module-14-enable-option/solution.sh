sed -i 's|  # Declare backup.enable here.|  options.backup.enable = lib.mkEnableOption "restic backups";|' restic.nix
