{
  title = "Rerun a build when files change";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.entr p.gnumake p.gcc p.tmux ];
}
