{
  title = "Fix a user who can't log in";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/pam-drill.nix {
    setup = ''
      chage -E 0 alice
    '';
  };
}
