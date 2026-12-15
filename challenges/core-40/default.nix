{
  title = "Find the module and offset of a crash without a debugger";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.elfutils p.binutils (import ../../lib/crash-tools.nix p) ];
  selfTest = false;
}
