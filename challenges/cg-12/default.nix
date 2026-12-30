{
  title = "Fix a cgroup that refuses a controller";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/cgroup-drill.nix ''
    mkdir lab
    sleep infinity &
    echo $! | tee /run/job.pid > lab/cgroup.procs
  '';
}
