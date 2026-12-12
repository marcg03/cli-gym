{
  title = "Insert another file";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim letter.txt";
  keys = [ "G" ":r footer.txt" "Enter" ":wq" "Enter" ];
}
