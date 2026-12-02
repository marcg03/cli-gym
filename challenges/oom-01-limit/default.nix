{
  title = "Fix a service killed for memory";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.cruncher = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig = { MemoryMax = "64M"; MemorySwapMax = 0; };
      script = ''
        head -c 100M /dev/zero | tail > /dev/null
        echo "cache loaded"
        exec sleep infinity
      '';
    };
  };
}
