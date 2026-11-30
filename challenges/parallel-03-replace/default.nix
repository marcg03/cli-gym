{
  title = "Build names from each argument";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.parallel ];
}
