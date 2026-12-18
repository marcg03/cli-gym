{
  title = "Find who holds a process";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.strace p.procps ];
  selfTest = false;
  ptrace = true;
}
