{
  title = "Run a command as another user";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice = { isNormalUser = true; };
    systemd.tmpfiles.rules = [ "f /home/alice/notes 0600 alice users - alice-secret-7c1" ];
  };
}
