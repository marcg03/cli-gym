{
  title = "Find who holds a file open";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.ledgerd = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      serviceConfig.ExecStart = "${pkgs.writeShellScriptBin "ledgerd" "exec 3>>/var/log/ledger.log; while :; do sleep 1; done"}/bin/ledgerd";
    };
  };
}
