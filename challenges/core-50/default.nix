{
  title = "Read a core against the build that made it";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.gcc p.gdb p.binutils p.elfutils ];
  selfTest = false;
}
