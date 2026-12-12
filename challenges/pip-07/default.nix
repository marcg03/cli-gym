{
  title = "Find and fix a broken requirement";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ (p.python3.withPackages (ps: [ ps.pip ps.setuptools ps.wheel ps.build ps.twine ps.pytest ])) ];
}
