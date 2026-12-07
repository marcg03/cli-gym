{
  title = "Stage an install with DESTDIR";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.gcc p.gnumake p.autoconf p.automake p.perl p.gnum4 ];
}
