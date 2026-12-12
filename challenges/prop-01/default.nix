{
  title = "List mounts that don't propagate";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.gym-mounts = {
      wantedBy = [ "multi-user.target" ];
      before = [ "getty.target" ];
      serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
      path = [ pkgs.util-linux pkgs.coreutils ];
      script = ''
        mkdir -p /srv/a /srv/b /srv/c
        mount -t tmpfs a /srv/a; mount --make-private /srv/a
        mount -t tmpfs b /srv/b; mount --make-unbindable /srv/b
        mount -t tmpfs c /srv/c
      '';
    };
  };
}
