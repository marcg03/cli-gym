{
  title = "Select whole lines";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = [ "helix" ];
  open = "hx server.conf";
  keys = [ "x" "x" "x" "d" ":wq" "Enter" ];
  maxKeys = 8;
}
