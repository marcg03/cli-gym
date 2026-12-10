{
  title = "Change the hostname";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
    };
    # a plain file, not a link into the read-only store, so hostnamectl can write it
    config.environment.etc.hostname.mode = "0644";
  };
}
