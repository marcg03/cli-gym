{
  title = "Drop one capability with capsh";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  tools = p: [ p.libcap ];
  machine = { };
}
