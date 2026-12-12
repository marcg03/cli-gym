{
  title = "Give a running service a new group";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.groups.devs = { };
    users.users.alice.isNormalUser = true;
    systemd.tmpfiles.rules = [ "d /srv/shared 2770 root devs -" ];
    systemd.services.sync = {
      wantedBy = [ "multi-user.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.User = "alice";
      script = "while true; do date > /srv/shared/last || true; sleep 2; done";
    };
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" "sync.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils shadow ];
      serviceConfig.Type = "oneshot";
      script = ''
        usermod -aG devs alice
      '';
    };
  };
}
