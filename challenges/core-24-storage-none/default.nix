{
  title = "Make systemd keep the cores";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.gdb ];
  machine = import ../../lib/core-drill.nix {
    crashed = true;
    config.systemd.coredump.settings.Coredump.Storage = "none";
  };
}
