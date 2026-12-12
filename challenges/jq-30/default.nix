{
  title = "Change values at every depth";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.jq ];
}
