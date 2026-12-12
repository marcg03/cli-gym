{
  title = "See what a user may run with sudo";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice = { isNormalUser = true; };
    security.sudo.extraRules = [{ users = [ "alice" ]; commands = [{ command = "/run/current-system/sw/bin/journalctl"; options = [ "NOPASSWD" ]; }]; }];
  };
}
