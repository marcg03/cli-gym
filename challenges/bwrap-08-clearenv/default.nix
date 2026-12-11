{
  title = "Start a sandbox with a clean environment";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.bubblewrap ];
  machine = { };
}
