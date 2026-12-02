{
  title = "Allow one command with sudo";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice = { isNormalUser = true; password = "alice"; };
    systemd.services.greeter.serviceConfig.ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
  };
}
