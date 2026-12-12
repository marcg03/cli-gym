{
  title = "Get a core file from a crash";
  difficulty = "easy";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.gcc p.gdb ];
  machine = import ../../lib/core-drill.nix {
    coredump = false;
  };
}
