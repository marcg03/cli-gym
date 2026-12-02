{
  title = "Call a D-Bus method";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.greeter.serviceConfig.ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
  };
}
