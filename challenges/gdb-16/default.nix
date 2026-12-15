{
  title = "Let a user debug their own processes";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.gdb p.procps ];
  selfTest = false;
  machine = { boot.kernel.sysctl."kernel.yama.ptrace_scope" = 1; users.users.alice.isNormalUser = true; };
}
