{
  title = "Find the process using the most memory";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }:
    {
      systemd.services.hog = {
        wantedBy = [ "multi-user.target" ];
        after = [ "gym-setup.service" ];
        before = [ "getty.target" ];
        serviceConfig.ExecStart = "${pkgs.python3Minimal}/bin/python3 -c 'import time; b = bytearray(96 << 20); time.sleep(1e9)'";
      };
    };
}
