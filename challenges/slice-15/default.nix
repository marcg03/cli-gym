{
  title = "Limit all the processes of one user";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    config.users.users.alice = { isNormalUser = true; uid = 1000; linger = true; };
  };
}
