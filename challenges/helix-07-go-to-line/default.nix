{
  title = "Go to a line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx report.txt";
  keys = [ ":17" "Enter" "x" "d" ":wq" "Enter" ];
}
