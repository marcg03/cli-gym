{
  title = "Install a Python CLI tool";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ (import ../../lib/uv.nix p) p.python3 ];
}
