{
  title = "Amend the last commit";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ./init.sh;
  tools = p: [ p.git p.lazygit ];
  open = "lazygit --use-config-file=${../../lib/lazygit.yml} --path project";
  keys = [ "Space" "A" "Enter" "q" ];
}
