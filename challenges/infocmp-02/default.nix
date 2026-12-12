{
  title = "List capabilities one per line";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  tools = p: [ p.ncurses ];
  # Works on its terminal: the self-test runs on a pty.
  tty = true;
}
