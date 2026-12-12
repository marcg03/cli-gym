{
  title = "Read a file behind closed folders";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice.isNormalUser = true;
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        mkdir -p /srv/app/conf
        echo "port = 8080" > /srv/app/conf/app.ini
        echo hunter2 > /srv/app/conf/secret.key
        chmod 644 /srv/app/conf/app.ini
        chmod 600 /srv/app/conf/secret.key
        chmod 700 /srv/app
        chmod 750 /srv/app/conf
      '';
    };
  };
}
