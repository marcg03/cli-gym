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
    # No static hostname (/etc/hostname), so a transient one is used. The boot
    # name gym comes from the kernel command line instead.
    config = { lib, ... }: {
      networking.hostName = lib.mkForce "";
      boot.kernelParams = [ "systemd.hostname=gym" ];
    };
  };
}
