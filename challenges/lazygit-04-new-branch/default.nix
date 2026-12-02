{
  title = "Make a branch";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  setup = ./setup.sh;
  tools = [ "git" "lazygit" ];
  open = "lazygit --use-config-file=${./lazygit.yml} --path project";
  keys = [ "3" "n" "fix-typo" "Enter" "q" ];
}
