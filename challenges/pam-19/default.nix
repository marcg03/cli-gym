{
  title = "Fix a typo that locks out su";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/pam-drill.nix {
    setup = ''
      sed -i 's|pam_unix.so likeauth|pam_unx.so likeauth|' /etc/pam.d/su
      gym-try-su alice bob bob || true
    '';
  };
}
