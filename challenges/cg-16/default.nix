{
  title = "Find the service that hit its memory limit";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.api = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
        MemoryMax = "30M";
        OOMPolicy = "continue";
      };
    };
    systemd.services.mailer = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.bash}/bin/bash -c '${pkgs.coreutils}/bin/tail /dev/zero; exec ${pkgs.coreutils}/bin/sleep infinity'";
        MemoryMax = "30M";
        OOMPolicy = "continue";
      };
    };
    systemd.services.indexer = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
        MemoryMax = "30M";
        OOMPolicy = "continue";
      };
    };
  };
}
