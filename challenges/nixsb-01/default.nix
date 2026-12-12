{
  title = "See what a Nix build sandbox holds";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1024;
  machine = import ../../lib/nix-vm.nix { };
}
