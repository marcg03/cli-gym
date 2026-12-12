{
  title = "Show a sandbox a file from a pipe";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.bubblewrap ];
  machine = { };
}
