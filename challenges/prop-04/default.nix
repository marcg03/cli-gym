{
  title = "Make one mount private";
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
      script = "mkdir -p /srv/data; mount -t tmpfs data /srv/data; mount --make-shared /srv/data";
    };
  };
}
