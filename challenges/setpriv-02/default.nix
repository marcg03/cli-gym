{
  title = "Run a command as a user with their groups";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/box-check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = { users.users.alice = { isNormalUser = true; extraGroups = [ "video" ]; }; };
}
