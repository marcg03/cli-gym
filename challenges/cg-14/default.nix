{
  title = "Kill every process of a cgroup";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/cgroup-drill.nix ''
    mkdir -p lab/a/deep lab/b
    for d in lab lab/a lab/a/deep lab/b; do
      sleep infinity &
      echo $! > $d/cgroup.procs
    done
  '';
}
