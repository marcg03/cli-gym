{
  title = "Move a process into a cgroup";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/cgroup-drill.nix ''
    mkdir lab
    sleep 4242 &
    echo $! > /run/job.pid
  '';
}
