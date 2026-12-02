{
  title = "Commit one file";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ./init.sh;
  tools = p: [ p.git p.lazygit ];
  open = "lazygit --use-config-file=${../../lib/lazygit.yml} --path project";
  keys = [ "j" "j" "Space" "c" "update notes" "Enter" "q" ];
}
