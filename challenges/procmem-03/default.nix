{
  title = "Patch the code of a running program";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.binutils p.xxd p.procps (import ../../lib/crash-tools.nix p) ];
  selfTest = false;
  ptrace = true;
}
