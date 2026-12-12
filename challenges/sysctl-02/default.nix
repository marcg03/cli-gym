{
  title = "Change a kernel setting now";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { boot.kernel.sysctl."vm.swappiness" = 60; };
}
