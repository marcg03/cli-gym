{
  title = "Substitute on some lines";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim hosts.txt";
  keys = [ ":2,4s/old/new/" "Enter" ":wq" "Enter" ];
}
