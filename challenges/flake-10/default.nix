{
  title = "Stamp a build with its git revision";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ (import ../../lib/nix.nix p) p.git ];
}
