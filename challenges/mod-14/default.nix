{
  title = "Fix a script that says every module is loaded";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  machine = { pkgs, ... }: {
    boot.kernelModules = [ "veth" ];
  };
}
