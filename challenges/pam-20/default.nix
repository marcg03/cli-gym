{
  title = "Fix a jump that skips too little";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/pam-drill.nix {
    setup = ''
      mkdir -p /usr/local/bin
      printf '#!/bin/sh\necho "$PAM_RUSER -> $PAM_USER" >> /var/log/su-failed.log\n' > /usr/local/bin/su-failed
      chmod 755 /usr/local/bin/su-failed
      stack su <<'STACK'
      auth      sufficient                  pam_rootok.so
      auth      [success=1 default=ignore]  pam_unix.so
      auth      optional                    pam_exec.so quiet /usr/local/bin/su-failed
      auth      requisite                   pam_deny.so
      auth      required                    pam_permit.so
      account   required                    pam_unix.so
      password  required                    pam_unix.so
      session   required                    pam_unix.so
      STACK
    '';
  };
}
