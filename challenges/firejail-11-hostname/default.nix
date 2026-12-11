{
  title = "Give a firejail sandbox its own hostname";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.firejail ];
  machine = { };
}
