{
  title = "Split the window";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim a.txt";
  keys = [ "yy" ":sp b.txt" "Enter" "p" ":wq" "Enter" ":q" "Enter" ];
}
