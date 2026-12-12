{
  title = "Give a folder tree to a user";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = {
    users.users.alice = { isNormalUser = true; extraGroups = [ "audio" ]; };
    users.users.bob.isNormalUser = true;
    users.groups.devs = { };
  };
}
