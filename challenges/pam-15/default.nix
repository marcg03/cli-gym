{
  title = "Refuse before the password prompt";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/pam-drill.nix {
    setup = ''
      stack su <<'STACK'
      auth      sufficient  pam_rootok.so
      auth      required    pam_unix.so
      auth      required    pam_wheel.so use_uid
      account   required    pam_unix.so
      password  required    pam_unix.so
      session   required    pam_unix.so
      STACK
    '';
  };
}
