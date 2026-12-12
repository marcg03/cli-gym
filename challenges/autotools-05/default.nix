{
  title = "Choose the compiler flags at configure time";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.gcc p.gnumake p.autoconf p.automake p.perl p.gnum4 ];
}
