{
  title = "Run a container in a user namespace";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = import ../../lib/rootfs.nix { path = "/srv/ct"; };
}
