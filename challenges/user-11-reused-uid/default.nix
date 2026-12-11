{
  title = "Clean up before a uid is reused";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice = { isNormalUser = true; uid = 1000; };
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils findutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        mkdir -p /srv/projects/web /var/tmp/cache /opt/tools /var/lib/gym
        echo x > /srv/projects/web/app.js
        echo x > "/srv/projects/web/old notes.md"
        echo x > /var/tmp/cache/blob
        echo x > /opt/tools/sync.sh
        echo x > /srv/projects/legacy.c
        echo x > /srv/projects/README
        chown 1001:100 /srv/projects/web /srv/projects/web/app.js "/srv/projects/web/old notes.md" /var/tmp/cache /var/tmp/cache/blob /opt/tools/sync.sh
        chown 1002:100 /srv/projects/legacy.c
        find / -xdev -uid 1001 > /var/lib/gym/uid1001.list
      '';
    };
  };
}
