{
  title = "Check if a module is loaded";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    boot.kernelModules = [ "dummy" "veth" ];
  };
}
