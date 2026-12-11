{
  title = "Fix a wheel check that never runs";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/pam-drill.nix {
    setup = ''
      sed -i '/^auth sufficient .*pam_unix.so/a auth required pam_wheel.so use_uid' /etc/pam.d/su
    '';
  };
}
