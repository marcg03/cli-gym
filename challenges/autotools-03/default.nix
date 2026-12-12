{
  title = "No configure script in the checkout";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.gcc p.gnumake p.autoconf p.automake p.perl p.gnum4 ];
}
