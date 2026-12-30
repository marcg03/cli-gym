{
  title = "Limit every user, whoever logs in";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    config.users.users.alice = { isNormalUser = true; uid = 1000; linger = true; };
  };
}
