{
  title = "Search";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "vim build.log";
  keys = [ "/BROKEN" "Enter" "dd" ":wq" "Enter" ];
}
