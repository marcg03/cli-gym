{
  title = "Set a user's limits with pam_limits";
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
      account   required    pam_unix.so
      password  required    pam_unix.so
      session   required    pam_unix.so
      session   required    pam_limits.so conf=/etc/security/limits.conf
      STACK
      mkdir -p /etc/security
      printf '# <domain> <type> <item> <value>\n' > /etc/security/limits.conf
    '';
  };
}
