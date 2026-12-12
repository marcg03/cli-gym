{
  title = "Make a process dump core";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.gdb ];
  machine = import ../../lib/core-drill.nix {
    coredump = false;
    programs = { sleeper = ./sleeper.c; };
    units = _: {
      "sleeper.service" = ''
        [Unit]
        Description=Wait for nothing

        [Service]
        ExecStart=/opt/sleeper/sleeper
        StateDirectory=sleeper
        WorkingDirectory=/var/lib/sleeper
        LimitCORE=infinity

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "sleeper.service" ];
  };
}
