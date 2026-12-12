{
  title = "List the crashes systemd caught";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/core-drill.nix {
    crashed = true;
  };
}
