{
  title = "Show only kernel warnings and errors";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  machine = { boot.kernel.sysctl."vm.swappiness" = 60; };
}
