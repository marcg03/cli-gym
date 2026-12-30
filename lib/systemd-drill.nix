# Machine config for the systemd drills. NixOS links /etc/systemd/system and
# /etc/tmpfiles.d read-only into the Nix store; here they are plain writable
# folders, as on other distros, so systemctl enable, edit, mask and new unit
# files work. units are the drill's unit files, written there as plain files,
# and enable lists the ones that start at boot.
#
#   machine = import ../../lib/systemd-drill.nix {
#     units = { pkgs, script }: { "greeter.service" = ''...''; };
#     enable = [ "greeter.service" ];
#   };
#
# script name text gives the path of a bash script, run as a process named name.
# Units written as plain files get systemd's PATH, which lacks sleep, cat and sed
# on NixOS, so the script adds them.
{ units ? (_: { }), enable ? [ ], config ? { } }:
{ lib, pkgs, ... }:
let
  script = name: text: "${pkgs.writeShellScriptBin name ''
    PATH=${lib.makeBinPath [ pkgs.coreutils pkgs.gnused ]}:$PATH
    ${text}''}/bin/${name}";
  files = units { inherit pkgs script; };
  writable = dir: ''
    if [ -L ${dir} ]; then
      cp -rP "$(readlink -f ${dir})" ${dir}.new
      chmod -R u+w ${dir}.new
      rm ${dir}
      mv ${dir}.new ${dir}
    fi
  '';
in
{
  imports = [ config ];
  system.activationScripts.systemdDrill = lib.stringAfter [ "etc" ] (
    writable "/etc/systemd/system" + writable "/etc/tmpfiles.d"
    + lib.concatStrings (lib.mapAttrsToList (name: text: ''
      install -m 644 ${pkgs.writeText name text} /etc/systemd/system/${name}
    '') files)
    + lib.concatMapStrings (name:
      let wants = "/etc/systemd/system/${if lib.hasSuffix ".timer" name then "timers" else "multi-user"}.target.wants";
      in ''
        mkdir -p ${wants}
        ln -sfn ../${name} ${wants}/${name}
      '') enable);
}
