{
  title = "Make a texture from an image";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/graphics/check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = pkgs: import ../../lib/graphics pkgs ./.;
  display = true;
}
