{
  title = "List the next times a calendar fires";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  tools = p: [ p.systemd ];
}
