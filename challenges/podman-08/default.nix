{
  title = "Mount a host folder read-only in a container";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  machine = import ../../lib/podman.nix { extra = ''
      mkdir -p /srv/data && echo hi > /srv/data/note
    ''; };
}
