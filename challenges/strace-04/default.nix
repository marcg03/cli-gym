{
  title = "Trace a running process";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.strace ];
  selfTest = false;
  ptrace = true;
}
