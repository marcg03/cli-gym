{
  title = "Read a setting of a service";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.worker = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      serviceConfig.ExecStart = "${pkgs.writeShellScriptBin "worker" "while :; do sleep 1; done"}/bin/worker";
      serviceConfig.Restart = "on-failure";
    };
  };
}
