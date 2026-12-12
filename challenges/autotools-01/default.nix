{
  title = "Build and install an autotools project";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.gcc p.gnumake p.autoconf p.automake p.perl p.gnum4 ];
}
