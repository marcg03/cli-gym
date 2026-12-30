{
  title = "Find a nested slice in the cgroup tree";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "db.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.coreutils}/bin/sleep infinity
        Slice=shop-data-main.slice

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "db.service" ];
  };
}
