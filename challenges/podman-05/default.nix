{
  title = "Read a container's output";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  machine = import ../../lib/podman.nix { extra = ''
      podman run -d --name chatty gym-app:1 sh -c 'cat /proc/sys/kernel/random/uuid; sleep infinity'
    ''; };
}
