{
  title = "Comment out a line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;
  tools = p: [ p.neovim ];
  open = "nvim cleanup.sh";
  keys = [ "j" "gcc" ":wq" "Enter" ];
}
