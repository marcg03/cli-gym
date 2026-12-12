{
  title = "Test a remote login with pamtester";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = { config, pkgs, ... }: {
    imports = [ (import ../../lib/pam-drill.nix { }) ];
    # sshd's PAM service, without sshd itself: pam_access in its account step.
    security.pam.services.sshd.rules.account.access = {
      order = config.security.pam.services.sshd.rules.account.unix.order - 10;
      control = "required";
      modulePath = "${pkgs.linux-pam}/lib/security/pam_access.so";
      settings.accessfile = "/etc/security/access.conf";
    };
    environment.etc."security/access.conf".text = ''
      # Who may log in, and from where. The first matching line wins.
      -:(wheel):10.1.0.0/16
      +:alice bob:10.0.0.0/8
      +:carol:192.168.0.0/16
      -:ALL:ALL
    '';
  };
}
