{
  title = "Amend the last commit";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  setup = ./setup.sh;
  tools = [ "git" "lazygit" ];
  open = "lazygit --use-config-file=${./lazygit.yml} --path project";
  keys = [ "Space" "A" "Enter" "q" ];
}
