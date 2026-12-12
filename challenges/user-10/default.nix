{
  title = "Find a second name for a uid";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice = { isNormalUser = true; uid = 1000; };
    users.users.bob = { isNormalUser = true; uid = 1001; };
    users.users.carol = { isNormalUser = true; uid = 1002; };
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils shadow ];
      serviceConfig.Type = "oneshot";
      script = ''
        useradd -o -u 1000 -M -s /run/current-system/sw/bin/nologin backup
        mkdir -p /srv/share
        echo dump > /srv/share/db.sql
        chown 1000 /srv/share/db.sql
      '';
    };
  };
}
