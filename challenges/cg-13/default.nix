{
  title = "Pause every process of a cgroup";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/cgroup-drill.nix ''
    mkdir lab
    for i in 1 2 3; do
      sleep infinity &
      echo $! > lab/cgroup.procs
    done
  '';
}
