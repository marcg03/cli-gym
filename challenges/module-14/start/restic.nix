{ lib, config, ... }:
{
  # Declare backup.enable here.

  config.timers = lib.mkIf config.backup.enable [ "restic-backup.timer" ];
}
