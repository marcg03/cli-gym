{
  title = "Stack a writable layer on a read-only one";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { systemd.tmpfiles.rules = [ "d /srv/ovl/lower 0755 root root -" "f /srv/ovl/lower/app.conf 0644 root root - port=80" "f /srv/ovl/lower/old.log 0644 root root - x" "d /srv/ovl/upper 0755 root root -" "d /srv/ovl/work 0755 root root -" "d /srv/ovl/merged 0755 root root -" ]; };
}
