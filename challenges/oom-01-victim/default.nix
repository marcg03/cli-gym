{
  title = "Find what the OOM killer killed";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.cruncher = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.coreutils}/bin/tail /dev/zero";
        MemoryMax = "64M";
        MemorySwapMax = 0;
      };
    };
  };
}
