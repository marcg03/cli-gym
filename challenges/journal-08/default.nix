{
  title = "Filter by a journal field";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "chatty.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "chatty" "for i in 1 2 3 4 5 6 7 8; do echo \"step $i: user job $((i * 7))\"; done; echo done"}
        Type=oneshot

        [Install]
        WantedBy=multi-user.target
      '';
      "mixed.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "mixed" "echo '<6>starting'; echo '<3>disk sdb failing'; echo '<6>retrying'; echo '<3>disk sdb gone'; echo '<6>stopped'"}
        Type=oneshot

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "chatty.service" "mixed.service" ];
  };
}
