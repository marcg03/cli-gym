{
  title = "A missing Python dependency";
  difficulty = "easy";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ ((import ../../lib/nix.nix p).withStore [ (import ./ref.nix { pkgs = p; }).inputDerivation ]) ];
}
