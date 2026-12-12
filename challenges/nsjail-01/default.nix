{
  title = "Run a command once in nsjail";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  tools = p: [ p.nsjail ];
  machine = { };
}
