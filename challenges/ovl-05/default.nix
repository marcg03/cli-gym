{
  title = "Fix an overlay mount that fails";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = { pkgs, ... }: {
    systemd.tmpfiles.rules = [ "f /srv/ovl/lower/app.conf 0644 root root - port=80" "d /srv/ovl/merged 0755 root root -" "d /tmp/ovl-work 0755 root root -" ];
    systemd.services.gym-upper = {
      wantedBy = [ "multi-user.target" ];
      before = [ "getty.target" ];
      serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
      path = [ pkgs.util-linux pkgs.coreutils ];
      script = "mkdir -p /srv/ovl && mount -t tmpfs ovl /srv/ovl && mkdir -p /srv/ovl/upper /srv/ovl/lower /srv/ovl/merged && echo port=80 > /srv/ovl/lower/app.conf";
    };
  };
}
