{
  title = "Let a user in only from one network";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { config, pkgs, ... }: {
    imports = [
      (import ../../lib/pam-drill.nix {
        setup = ''
          mkdir -p /etc/security
          printf '# + or -, users, origins. The first matching line wins.\n+:ALL:ALL\n' > /etc/security/access.conf
        '';
      })
    ];
    # sshd's PAM service, without sshd itself: pam_access in its account step.
    security.pam.services.sshd.rules.account.access = {
      order = config.security.pam.services.sshd.rules.account.unix.order - 10;
      control = "required";
      modulePath = "${pkgs.linux-pam}/lib/security/pam_access.so";
      settings.accessfile = "/etc/security/access.conf";
    };
  };
}
