{
  title = "Make a module pass strict type checking";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ (p.python3.withPackages (ps: [ ps.mypy ])) ];
}
