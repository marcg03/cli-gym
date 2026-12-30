{
  title = "Fix a service that crawls without using CPU";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.cache = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.python3Minimal}/bin/python3 -c 'import time; b = bytearray(120 << 20); open(\"/run/cache.ready\", \"w\"); time.sleep(1e9)'";
        MemoryHigh = "32M";
      };
    };
  };
}
