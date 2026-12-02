{
  title = "Surround with quotes";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.helix ];
  open = "hx deploy.toml";
  keys = [ "/prod" "Enter" "ms\"" ":wq" "Enter" ];
}
