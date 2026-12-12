{
  title = "Read a kernel call trace";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { config, ... }: {
    boot.extraModulePackages = [ (config.boot.kernelPackages.callPackage ./module.nix { }) ];
    boot.kernelModules = [ "ledger" ];
  };
}
