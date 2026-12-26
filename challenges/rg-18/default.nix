{
  title = "Search only in folders with a given name";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.ripgrep ];
}
