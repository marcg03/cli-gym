{
  title = "Run a single test";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ (p.python3.withPackages (ps: [ ps.pytest ])) ];
}
