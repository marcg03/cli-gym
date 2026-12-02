{
  title = "Search";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx build.log";
  keys = [ "/BROKEN" "Enter" "x" "d" ":wq" "Enter" ];
}
