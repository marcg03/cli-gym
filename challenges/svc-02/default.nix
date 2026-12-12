{
  title = "Make a service read its new config";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = { pkgs, ... }: {
    systemd.services.greeter = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      serviceConfig.ExecStart = "${pkgs.writeShellScriptBin "greeter" "msg=$(cat /root/greeter.conf); while :; do echo \"$msg\" > /run/greeter.txt; sleep 1; done"}/bin/greeter";
    };
  };
}
