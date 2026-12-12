{
  title = "Find a PCI device's driver";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  disks = [ 64 ];
  machine = { pkgs, ... }: { environment.systemPackages = [ pkgs.pciutils ]; };
}
