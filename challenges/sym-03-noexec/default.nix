{
  title = "Run a script on a noexec mount";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    fileSystems."/data" = { device = "tmpfs"; fsType = "tmpfs"; options = [ "noexec" ]; };
    systemd.services.gym-files = {
      wantedBy = [ "multi-user.target" ];
      after = [ "data.mount" ];
      before = [ "getty.target" ];
      serviceConfig.Type = "oneshot";
      script = "printf '#!/bin/sh\\necho backup done\\n' > /data/run.sh; chmod 755 /data/run.sh";
    };
  };
}
