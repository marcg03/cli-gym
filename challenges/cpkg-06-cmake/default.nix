{
  title = "Package a CMake project";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ ((import ../../lib/nix.nix p).withStore [ p.stdenv p.cmake ]) ];
}
