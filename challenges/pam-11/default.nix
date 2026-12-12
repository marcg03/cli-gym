{
  title = "Run a script on every su";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/pam-drill.nix {
    setup = ''
      mkdir -p /usr/local/bin
      printf '#!/bin/sh\necho "$PAM_RUSER -> $PAM_USER" >> /var/log/su.log\n' > /usr/local/bin/su-log
      chmod 755 /usr/local/bin/su-log
    '';
  };
}
