Declare `backup.enable` in `restic.nix` with `lib.mkEnableOption`, so backups
are off unless a host turns them on.
