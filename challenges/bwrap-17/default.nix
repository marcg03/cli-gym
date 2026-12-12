{
  title = "Build a minimal sandbox from nothing";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  tools = p: [ p.bubblewrap ];
  machine = { };
}
