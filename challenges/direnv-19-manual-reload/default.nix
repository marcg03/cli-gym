{
  title = "Rebuild a dev shell only by hand";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ (import ../../lib/direnv.nix p) (import ../../lib/nix.nix p) ];
}
