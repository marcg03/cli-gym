{
  title = "Limit a command in several ways, under a name";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = import ../../lib/limit-drill.nix { };
}
