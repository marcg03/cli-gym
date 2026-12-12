{
  title = "Find what an overlay deleted";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { systemd.tmpfiles.rules = [ "d /srv/ovl/lower 0755 root root -" "f /srv/ovl/lower/app.conf 0644 root root - port=80" "f /srv/ovl/lower/old.log 0644 root root - x" "f /srv/ovl/lower/cache.db 0644 root root - x" "f /srv/ovl/lower/keep.txt 0644 root root - x" "d /srv/ovl/upper 0755 root root -" "d /srv/ovl/work 0755 root root -" "d /srv/ovl/merged 0755 root root -" ];
    systemd.services.gym-overlay = {
      wantedBy = [ "multi-user.target" ];
      after = [ "systemd-tmpfiles-setup.service" ];
      before = [ "getty.target" ];
      serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
      path = [ "/run/current-system/sw" ];
      script = "mount -t overlay overlay -o lowerdir=/srv/ovl/lower,upperdir=/srv/ovl/upper,workdir=/srv/ovl/work /srv/ovl/merged; rm /srv/ovl/merged/old.log /srv/ovl/merged/cache.db; echo new > /srv/ovl/merged/new.txt";
    };
  };
}
