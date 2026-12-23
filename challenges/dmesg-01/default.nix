{
  title = "Show only kernel warnings and errors";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  # Known messages of each level, so the answer never depends on what the VM's
  # kernel happened to log. The journal gets no kernel messages here, so
  # journalctl -k can't answer.
  machine = {
    services.journald.settings.Journal.ReadKMsg = false;
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      before = [ "getty.target" ];
      serviceConfig.Type = "oneshot";
      script = ''
        echo '<6>gym disk vdb attached' > /dev/kmsg
        echo '<4>gym eth0 link is flapping' > /dev/kmsg
        echo '<3>gym I/O error on vdb sector 2048' > /dev/kmsg
        echo '<5>gym filesystem mounted' > /dev/kmsg
      '';
    };
  };
}
