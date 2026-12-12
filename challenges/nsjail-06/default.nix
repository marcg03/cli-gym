{
  title = "Keep the network in an nsjail";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.nsjail ];
  machine = { };
}
