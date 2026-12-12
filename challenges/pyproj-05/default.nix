{
  title = "Check a release before uploading";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ (p.python3.withPackages (ps: [ ps.pip ps.setuptools ps.wheel ps.build ps.twine ps.pytest ])) ];
}
