{
  title = "Filter a system call in nsjail";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.nsjail ];
  machine = { };
}
