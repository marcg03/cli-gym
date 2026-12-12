{
  title = "Test passwords with pamtester";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = {
    imports = [ (import ../../lib/pam-drill.nix { }) ];
    users.users.dave = { isNormalUser = true; password = "maple-17"; };
  };
}
