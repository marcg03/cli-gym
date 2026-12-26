{
  title = "Pass a variable to programs";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  # The check reads your shell's environment, which the self-test's solution,
  # run in a shell of its own, can't change.
  selfTest = false;
}
