{
  title = "Run a command with a read-only file system";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  tools = p: [ p.bubblewrap ];
  machine = { };
}
