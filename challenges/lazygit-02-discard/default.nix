{
  title = "Discard a file's changes";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  setup = ./setup.sh;
  tools = [ "git" "lazygit" ];
  open = "lazygit --use-config-file=${./lazygit.yml} --path project";
  keys = [ "j" "d" "Enter" "q" ];
  maxKeys = 6;
}
