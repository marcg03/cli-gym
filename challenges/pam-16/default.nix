{
  title = "Find why limits.conf is ignored";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/pam-drill.nix {
    setup = ''
      stack su <<'STACK'
      auth      sufficient  pam_rootok.so
      auth      required    pam_unix.so
      account   required    pam_unix.so
      password  required    pam_unix.so
      session   required    pam_unix.so
      session   required    pam_limits.so
      STACK
      mkdir -p /etc/security
      printf 'alice soft nofile 4096\n' > /etc/security/limits.conf
    '';
  };
}
