{
  title = "Unlock a locked-out user";
  difficulty = "easy";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/pam-drill.nix {
    setup = ''
      stack su <<'STACK'
      auth      sufficient               pam_rootok.so
      auth      required                 pam_faillock.so preauth deny=3 unlock_time=600
      auth      [success=1 default=bad]  pam_unix.so
      auth      [default=die]            pam_faillock.so authfail deny=3 unlock_time=600
      auth      sufficient               pam_faillock.so authsucc deny=3 unlock_time=600
      account   required                 pam_faillock.so
      account   required                 pam_unix.so
      password  required                 pam_unix.so
      session   required                 pam_unix.so
      STACK
      for i in 1 2 3; do gym-try-su bob alice guess$i || true; done
    '';
  };
}
