{
  title = "Squash a commit";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ./init.sh;
  tools = p: [ p.git p.lazygit ];
  open = "lazygit --use-config-file=${../../lib/lazygit.yml} --path project";
  keys = [ "4" "s" "Enter" "q" ];
}
