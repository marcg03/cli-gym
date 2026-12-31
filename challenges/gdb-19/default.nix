{
  title = "Walk a linked list in a core dump";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.gcc p.gdb ];
}
