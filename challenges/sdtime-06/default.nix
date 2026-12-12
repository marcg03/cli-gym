{
  title = "A timer fires at 08:18";
  kind = "react";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.systemd ];
}
