{
  title = "Select inside quotes";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx app.conf";
  keys = [ "f\"" "l" "mi\"" "c" "prod" "Escape" ":wq" "Enter" ];
}
