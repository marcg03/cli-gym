{
  title = "uv as a faster pip and venv";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ (import ../../lib/uv.nix p) p.python3 ];
}
