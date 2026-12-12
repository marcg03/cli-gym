{
  title = "Limit an nsjail's memory with cgroup v2";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.nsjail ];
  machine = { };
}
