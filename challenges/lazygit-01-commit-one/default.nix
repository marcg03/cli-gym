{
  title = "Commit one file";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  setup = ./setup.sh;
  tools = [ "git" "lazygit" ];
  open = "lazygit --use-config-file=${./lazygit.yml} --path project";
  keys = [ "j" "j" "Space" "c" "update notes" "Enter" "q" ];
  maxKeys = 20;
}
