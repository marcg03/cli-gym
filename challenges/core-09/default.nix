{
  title = "Dump a running process";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.gcc p.gdb ];
  selfTest = false;
  ptrace = true;
}
