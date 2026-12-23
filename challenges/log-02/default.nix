{
  title = "Show kernel log times as dates";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  # The journal gets no kernel messages here, so journalctl -k can't answer.
  machine = { pkgs, ... }: {
    services.journald.settings.Journal.ReadKMsg = false;
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod lvm2 util-linux coreutils procps systemd ];
      serviceConfig.Type = "oneshot";
      script = ''
        echo "<6>gym: eth1 link up" > /dev/kmsg
        echo "<3>gym: vdb: I/O error, sector 81920" > /dev/kmsg
        echo "<4>gym: eth1 link flapping" > /dev/kmsg
      '';
    };
  };
}
