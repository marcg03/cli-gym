{
  title = "Find a process's working folder";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.hog = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      serviceConfig.ExecStart = "${pkgs.writeShellScriptBin "hog" "while :; do sleep 1; done"}/bin/hog";
      serviceConfig.StateDirectory = "hog"; serviceConfig.WorkingDirectory = "/var/lib/hog";
    };
  };
}
