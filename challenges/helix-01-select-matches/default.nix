{
  title = "Change every match at once";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = [ "helix" ];
  open = "hx cache.conf";
  keys = [ "%" "s" "tmp_" "Enter" "c" "cache_" "Escape" ":wq" "Enter" ];
  maxKeys = 20;
}
