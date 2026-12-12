{
  title = "Start a service";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.greeter = {
      after = [ "gym-setup.service" ];
      serviceConfig.ExecStart = "${pkgs.writeShellScriptBin "greeter" "while :; do sleep 1; done"}/bin/greeter";
    };
  };
}
