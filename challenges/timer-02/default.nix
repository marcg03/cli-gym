{
  title = "Read a calendar expression";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
    };
  };
}
