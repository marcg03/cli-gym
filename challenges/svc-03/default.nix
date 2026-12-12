{
  title = "Read a service's log";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.backup = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      serviceConfig.ExecStart = "${pkgs.writeShellScriptBin "backup" "echo \"trying storage-3: ok\"; echo \"trying storage-7: connection refused\"; echo \"backup: giving up\"; exit 1"}/bin/backup";
      serviceConfig.Type = "oneshot";
    };
  };
}
