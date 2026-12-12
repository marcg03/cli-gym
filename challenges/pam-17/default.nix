{
  title = "Fix su accepting any password";
  difficulty = "easy";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/pam-drill.nix {
    setup = ''
      stack su <<'STACK'
      auth      sufficient  pam_rootok.so
      auth      sufficient  pam_permit.so
      auth      required    pam_unix.so
      account   required    pam_unix.so
      password  required    pam_unix.so
      session   required    pam_unix.so
      STACK
    '';
  };
}
