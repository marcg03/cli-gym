{
  title = "Test the account step with pamtester";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = {
    imports = [
      (import ../../lib/pam-drill.nix {
        setup = ''
          passwd -l carol
          chage -E 0 dave
          chage -d 0 erin
        '';
      })
    ];
    users.users.dave = { isNormalUser = true; password = "dave"; };
    users.users.erin = { isNormalUser = true; password = "erin"; };
  };
}
