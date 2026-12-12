{
  title = "Check a unit file for mistakes";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "broken.service" = ''
        [Unit]
        Description=broken

        [Service]
        ExecStrat=/run/current-system/sw/bin/true
      '';
    };
  };
}
