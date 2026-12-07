{
  title = "Package a prebuilt binary";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ ((import ../../lib/nix.nix p).withStore [ p.stdenv p.autoPatchelfHook ]) ];
}
