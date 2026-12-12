{
  title = "Read a file inside a service's mount namespace";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.vault = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig.PrivateTmp = true;
      path = [ pkgs.coreutils ];
      script = "cat /proc/sys/kernel/random/uuid > /tmp/key; exec sleep infinity";
    };
  };
}
