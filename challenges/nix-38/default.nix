{
  title = "The source says 256, the program says 4096";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ../../lib/depsrc/start;
  init = ./init.sh;
  tools = import ../../lib/depsrc.nix;
}
