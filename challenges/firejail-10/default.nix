{
  title = "Turn on firejail's syscall filter";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.firejail ];
  machine = { };
}
