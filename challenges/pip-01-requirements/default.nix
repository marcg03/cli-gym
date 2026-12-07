{
  title = "Install a requirements file";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ (p.python3.withPackages (ps: [ ps.pip ps.setuptools ps.wheel ps.build ps.twine ps.pytest ])) ];
}
