{
  title = "Tell built-in modules from loadable ones";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    boot.kernelModules = [ "veth" ];
  };
}
