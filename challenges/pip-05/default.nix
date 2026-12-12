{
  title = "Upgrade an installed package";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ (p.python3.withPackages (ps: [ ps.pip ps.setuptools ps.wheel ps.build ps.twine ps.pytest ])) ];
}
