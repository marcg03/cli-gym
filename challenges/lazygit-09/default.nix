{
  title = "Stage one hunk";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ./init.sh;
  tools = p: [ p.git p.lazygit ];
  open = "lazygit --use-config-file=${../../lib/lazygit.yml} --path project";
  keys = [ "Enter" "Space" "Escape" "c" "spell two" "Enter" "q" ];
}
