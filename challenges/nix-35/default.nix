{
  title = "See what nixpkgs changes in a library";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ../../lib/depsrc/start;
  init = ../../lib/depsrc/init.sh;
  tools = import ../../lib/depsrc.nix;
}
