{
  title = "Read a user namespace's uid map";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.boxed = {
      wantedBy = [ "multi-user.target" ];
      path = [ pkgs.util-linux pkgs.coreutils ];
      script = ''
        unshare -U sleep infinity &
        sleep 1
        echo "0 100000 65536" > /proc/$!/uid_map
        wait
      '';
    };
  };
}
