{
  title = "Search for text that starts with a dash";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.ripgrep ];
}
