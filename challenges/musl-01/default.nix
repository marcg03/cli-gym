{
  title = "Build a static program with musl";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.gcc p.binutils p.glibc.static p.pkgsStatic.stdenv.cc ];
  selfTest = false;
}
