{
  title = "Serve debug info to debuggers";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.gcc p.elfutils p.procps ];
  selfTest = false;
}
