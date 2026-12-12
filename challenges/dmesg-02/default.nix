{
  title = "Spot a killed process in the kernel log";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: { systemd.services.hog = { wantedBy = [ "multi-user.target" ]; serviceConfig = { Type = "oneshot"; MemoryMax = "64M"; }; script = "${pkgs.python3}/bin/python3 -c \"x = bytearray(300 * 2**20)\" || true"; }; boot.kernel.sysctl."vm.swappiness" = 60; };
}
