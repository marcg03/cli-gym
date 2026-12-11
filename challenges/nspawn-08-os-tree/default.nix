{
  title = "Fix a container folder nspawn refuses";
  difficulty = "easy";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = import ../../lib/rootfs.nix { path = "/srv/bare"; extra = "rm /srv/bare/etc/os-release"; };
}
