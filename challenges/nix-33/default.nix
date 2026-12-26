{
  title = "Unpack a library's release";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ../../lib/depsrc/start;
  init = ../../lib/depsrc/init.sh;
  tools = import ../../lib/depsrc.nix;
}
