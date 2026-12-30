{
  title = "Two commands, two versions of one library";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ../../lib/depsrc/init.sh;
  # What NixOS sets on a system built from a flake.
  env.NIX_PATH = "nixpkgs=flake:nixpkgs";
  tools = import ../../lib/depsrc.nix;
}
