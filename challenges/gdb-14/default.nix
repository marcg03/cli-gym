{
  title = "Force a function's return value in a running program";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.gcc p.gdb p.procps ];
  selfTest = false;
  ptrace = true;
}
