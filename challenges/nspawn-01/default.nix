{
  title = "Run a command in a container folder";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/rootfs.nix { path = "/srv/ct"; };
}
