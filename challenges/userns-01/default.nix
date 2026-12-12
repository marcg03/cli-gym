{
  title = "Be root in a user namespace";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { users.users.alice = { isNormalUser = true; }; };
}
