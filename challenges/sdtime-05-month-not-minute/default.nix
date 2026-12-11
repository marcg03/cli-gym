{
  title = "A 5-minute limit that never hits";
  kind = "react";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.systemd ];
}
