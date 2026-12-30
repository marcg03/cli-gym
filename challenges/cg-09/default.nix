{
  title = "Start a program inside a cgroup";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = import ../../lib/cgroup-drill.nix ''
    mkdir lab
  '';
}
