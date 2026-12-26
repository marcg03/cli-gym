{
  title = "Get a library's source as it is really built";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ../../lib/depsrc/start;
  init = ../../lib/depsrc/init.sh;
  tools = import ../../lib/depsrc.nix;
}
