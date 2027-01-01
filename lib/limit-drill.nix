# Machine config for the drills about running a command with limits. It adds
# note-run NAME, which the drill's scripts call first: it saves how the script was
# started to /run/NAME, for gym check, since the unit is gone once the script ends.
#   /run/NAME       pid, unit, cwd, and the script's environment
#   /run/NAME.unit  the unit's properties, from systemctl show
#
#   machine = import ../../lib/limit-drill.nix { };
{ config ? { } }:
{ pkgs, ... }: {
  imports = [ config ];
  environment.systemPackages = [
    (pkgs.writeShellScriptBin "note-run" ''
      PATH=${pkgs.lib.makeBinPath [ pkgs.coreutils pkgs.gnused pkgs.systemd ]}
      cgroup=$(sed -n 's/^0:://p' /proc/$PPID/cgroup)
      unit=''${cgroup##*/}
      user=
      case $cgroup in */user@*.service/*) user=--user; export XDG_RUNTIME_DIR=/run/user/$UID ;; esac
      { echo "pid=$PPID"; echo "unit=$unit"; echo "user=$user"; echo "cwd=$PWD"; env; } > /run/$1
      systemctl $user show "$unit" > /run/$1.unit
    '')
  ];
}
