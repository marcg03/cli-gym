{
  title = "Name a crashing function from raw bytes alone";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.xxd (import ../../lib/crash-tools.nix p) ];
  selfTest = false;
}
