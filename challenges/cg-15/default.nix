{
  title = "Remove a cgroup";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/cgroup-drill.nix ''
    mkdir -p lab/a/deep lab/b
  '';
}
