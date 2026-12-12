{
  title = "Read the details of a crash";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/core-drill.nix {
    crashed = true;
  };
}
