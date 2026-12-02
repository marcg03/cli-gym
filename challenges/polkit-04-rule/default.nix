{
  title = "Allow an action with a polkit rule";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    security.polkit.enable = true;
    users.users.alice = { isNormalUser = true; password = "alice"; };
    systemd.services.greeter.serviceConfig.ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
  };
}
