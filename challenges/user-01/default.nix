{
  title = "List a user's groups";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  machine = {
    users.users.alice = { isNormalUser = true; extraGroups = [ "audio" ]; };
    users.users.bob.isNormalUser = true;
    users.groups.devs = { };
  };
}
