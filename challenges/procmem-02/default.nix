{
  title = "Change a running program's variable without a debugger";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.binutils p.xxd p.procps (import ../../lib/crash-tools.nix p) ];
  selfTest = false;
  ptrace = true;
}
