{
  title = "Match repeated code";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p."ast-grep" ];
}
