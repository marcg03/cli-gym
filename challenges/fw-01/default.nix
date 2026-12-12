{
  title = "Fix a driver missing its firmware";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { config, pkgs, ... }: {
    boot.extraModulePackages = [ (config.boot.kernelPackages.callPackage ./module.nix { }) ];
    boot.kernelModules = [ "ledger" ];
    systemd.services.gym-files = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      serviceConfig.Type = "oneshot";
      script = "mkdir -p /root/vendor; head -c 4096 /dev/urandom > /root/vendor/ledger.bin";
    };
  };
}
