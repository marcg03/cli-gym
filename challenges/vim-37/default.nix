{
  title = "Open another file";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim a.txt";
  keys = [ "A!" "Escape" ":w" "Enter" ":e b.txt" "Enter" "A!" "Escape" ":wq" "Enter" ];
}
