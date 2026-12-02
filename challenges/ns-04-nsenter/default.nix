{
  title = "Look inside a namespace";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.isolated = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = [ pkgs.util-linux pkgs.iproute2 pkgs.bash ];
      script = "exec unshare -n sh -c 'ip link add vault0 type dummy; exec sleep infinity'";
    };
  };
}
