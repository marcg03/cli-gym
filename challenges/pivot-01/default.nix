{
  title = "Switch a process's root with pivot_root";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }:
  let closure = pkgs.closureInfo { rootPaths = [ pkgs.busybox ]; };
  in {
    systemd.services.gym-jail = {
      wantedBy = [ "multi-user.target" ];
      before = [ "getty.target" ];
      serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
      path = [ pkgs.coreutils pkgs.findutils ];
      script = ''
        mkdir -p /srv/jail/bin /srv/jail/nix/store /srv/jail/oldroot /srv/jail/proc
        xargs -I{} cp -a {} /srv/jail/nix/store/ < ${closure}/store-paths
        for c in sh ls cat sleep mount umount echo; do ln -s ${pkgs.busybox}/bin/busybox /srv/jail/bin/$c; done
        echo "the jail" > /srv/jail/README
      '';
    };
  };
}
