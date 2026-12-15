{
  title = "Fix a static link that can't find a math function";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.gcc p.binutils p.glibc.static ];
  selfTest = false;
}
