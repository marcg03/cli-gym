{
  title = "Build a source distribution";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ (p.python3.withPackages (ps: [ ps.pip ps.setuptools ps.wheel ps.build ps.twine ps.pytest ])) ];
}
