{
  title = "Use a pkg-config library from CMake";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.gcc p.gnumake p.cmake p.binutils p.pkg-config ];
}
