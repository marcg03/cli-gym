{
  title = "Debug a crash systemd caught";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.gdb ];
  machine = import ../../lib/core-drill.nix {
    crashed = true;
  };
}
