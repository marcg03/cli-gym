{
  title = "Read a process's capabilities";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.worker = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig = { User = "nobody"; AmbientCapabilities = "CAP_NET_BIND_SERVICE"; ExecStart = "${pkgs.coreutils}/bin/sleep infinity"; };
    };
    environment.systemPackages = [ pkgs.libcap ];
  };
}
