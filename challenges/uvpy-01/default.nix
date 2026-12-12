{
  title = "Start a Python project with uv";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ (import ../../lib/uv.nix p) p.python3 ];
}
