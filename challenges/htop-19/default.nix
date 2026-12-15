{
  title = "Stop htop from always opening as a tree";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ../../lib/top-zoo.sh;
  start = ./start;
  tools = p: [ p.python3 p.htop ];
}
