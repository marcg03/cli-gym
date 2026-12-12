{
  title = "Show a host folder in a container";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = import ../../lib/rootfs.nix { path = "/srv/ct"; };
}
