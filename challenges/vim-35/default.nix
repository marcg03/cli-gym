{
  title = "Edit several files";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim a.txt b.txt";
  keys = [ "A!" "Escape" ":wn" "Enter" "A!" "Escape" ":wq" "Enter" ];
}
