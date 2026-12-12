{
  title = "Make login honor /etc/nologin";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/pam-drill.nix {
    setup = ''
      echo 'Down for maintenance until 14:00.' > /etc/nologin
    '';
  };
}
