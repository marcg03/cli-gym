{
  title = "Find a running container's leader";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/rootfs.nix {
    path = "/srv/web";
    config = { pkgs, ... }: {
      systemd.services.web = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-rootfs.service" ];
        script = "exec ${pkgs.systemd}/bin/systemd-nspawn -q -D /srv/web -M web /bin/sleep infinity";
      };
    };
  };
}
