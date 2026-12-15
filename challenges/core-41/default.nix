{
  title = "Find a crash's debug file by build ID by hand";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.elfutils (import ../../lib/crash-tools.nix p) ];
  selfTest = false;
}
