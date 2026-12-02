{
  title = "Replace characters";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx app.conf";
  keys = [ "j" "r" "p" ":wq" "Enter" ];
}
