{
  title = "Fix too many open files";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.indexer = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig.LimitNOFILE = 64;
      script = ''
        for i in $(seq 200); do exec {fd}</dev/null; done
        echo "indexing with 200 files open"
        exec sleep infinity
      '';
    };
  };
}
