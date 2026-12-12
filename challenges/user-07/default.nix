{
  title = "Run a command as another user";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = {
    users.users.alice = { isNormalUser = true; extraGroups = [ "audio" ]; };
    users.users.bob.isNormalUser = true;
    users.groups.devs = { };
  };
}
