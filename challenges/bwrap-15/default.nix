{
  title = "Fix a sandbox recipe that finds no shell";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.bubblewrap ];
  machine = { };
}
