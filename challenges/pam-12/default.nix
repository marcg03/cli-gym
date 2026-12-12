{
  title = "Refuse a group at login";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = {
    imports = [ (import ../../lib/pam-drill.nix { }) ];
    users.groups.contractors = { };
    users.users.carol.extraGroups = [ "contractors" ];
  };
}
