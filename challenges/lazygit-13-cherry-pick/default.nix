{
  title = "Cherry-pick a commit";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  init = ./init.sh;
  tools = p: [ p.git p.lazygit ];
  open = "lazygit --use-config-file=${../../lib/lazygit.yml} --path project";
  keys = [ "3" "j" "Enter" "C" "Escape" "4" "V" "Enter" "q" ];
}
