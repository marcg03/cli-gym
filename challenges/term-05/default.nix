{
  title = "Detect the terminal's colors in a script";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.ncurses ];
  # Works on its terminal: the self-test runs on a pty.
  tty = true;
}
