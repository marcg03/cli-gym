{
  title = "Mount something only one process sees";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { systemd.tmpfiles.rules = [ "f /srv/notes.txt 0644 root root - x" ]; };
}
