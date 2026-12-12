{
  title = "Stop a mount from leaking out of a namespace";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = { systemd.tmpfiles.rules = [ "d /srv/drop 0755 root root -" ]; };
}
