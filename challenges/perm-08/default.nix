{
  title = "Find files whose owner was deleted";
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
        mkdir -p /srv/web/img /srv/data /srv/backup
        for f in /srv/web/index.html /srv/web/img/logo.png /srv/data/notes.txt /srv/backup/old.tar; do echo x > "$f"; done
        echo x > "/srv/data/q3 report.txt"
        echo x > /srv/data/shared.csv
        chown alice /srv/web/index.html /srv/data/shared.csv
        chown 1500:100 /srv/web/img /srv/web/img/logo.png "/srv/data/q3 report.txt"
        chown 1501:100 /srv/backup/old.tar
        chown alice:1600 /srv/data/notes.txt
      '';
    };
  };
}
