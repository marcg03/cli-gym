{
  title = "Find who last changed a line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.git ];
}
