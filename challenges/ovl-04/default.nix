{
  title = "Stack two read-only layers";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { systemd.tmpfiles.rules = [ "f /srv/ovl/base/app.conf 0644 root root - port=80" "f /srv/ovl/base/base.txt 0644 root root - x" "f /srv/ovl/patch/app.conf 0644 root root - port=8080" "d /srv/ovl/merged 0755 root root -" ]; };
}
