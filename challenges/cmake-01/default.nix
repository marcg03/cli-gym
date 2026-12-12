{
  title = "Configure and build with CMake";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.gcc p.gnumake p.cmake p.binutils ];
}
