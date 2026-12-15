{
  title = "Change a running program's variable";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.gcc p.gdb ];
  selfTest = false;
  ptrace = true;
}
