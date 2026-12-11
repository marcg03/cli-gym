{
  title = "Read the environment from nix eval";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  tools = p: [ (import ../../lib/nix.nix p) ];
  env = { GREETING = "hello from the gym"; };
}
