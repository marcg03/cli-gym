{
  title = "Read a kernel call trace";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { config, ... }: {
    boot.extraModulePackages = [ (config.boot.kernelPackages.callPackage ./module.nix { }) ];
    boot.kernelModules = [ "ledger" ];
  };
}
