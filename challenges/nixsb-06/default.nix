{
  title = "Find what every build sandbox gets";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/nix-vm.nix { };
}
