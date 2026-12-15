{
  title = "Open htop on chosen processes only";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ../../lib/top-zoo.sh;
  tools = p: [ p.python3 p.htop ];
}
