{
  title = "Add a user to a group";
  difficulty = "medium";
  kind = "react";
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
