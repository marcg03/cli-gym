{
  title = "Run a command in firejail";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  tools = p: [ p.firejail ];
  machine = { };
}
