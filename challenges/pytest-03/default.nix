{
  title = "Rerun only what failed";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ (p.python3.withPackages (ps: [ ps.pytest ])) ];
}
