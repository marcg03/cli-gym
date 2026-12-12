{
  title = "Give an nsjail an empty /tmp";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.nsjail ];
  machine = { };
}
