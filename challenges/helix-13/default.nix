{
  title = "Surround with quotes";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  open = "hx deploy.toml";
  keys = [ "/prod" "Enter" "ms\"" ":wq" "Enter" ];
}
