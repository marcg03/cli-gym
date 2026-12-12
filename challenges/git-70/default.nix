{
  title = "Compare two versions of a branch";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.git ];
}
