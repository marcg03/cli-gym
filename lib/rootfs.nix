# A tiny root filesystem for the container drills, built at boot in a folder:
# busybox with its Nix closure, every busybox applet in /bin, an os-release and
# a hostname file. extra is more shell run after it, with tools on its PATH,
# config more NixOS config.
#
#   machine = import ../../lib/rootfs.nix { path = "/srv/ct"; };
{ path ? "/srv/ct", extra ? "", tools ? (p: [ ]), config ? { } }:
{ pkgs, ... }:
let closure = pkgs.closureInfo { rootPaths = [ pkgs.busybox ]; };
in {
  imports = [ config ];
  systemd.services.gym-rootfs = {
    wantedBy = [ "multi-user.target" ];
    before = [ "getty.target" ];
    serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
    path = [ pkgs.coreutils pkgs.findutils ] ++ tools pkgs;
    script = ''
      mkdir -p ${path}/bin ${path}/nix/store ${path}/etc ${path}/proc ${path}/sys ${path}/dev ${path}/tmp ${path}/root
      xargs -I{} cp -a {} ${path}/nix/store/ < ${closure}/store-paths
      for c in $(${pkgs.busybox}/bin/busybox --list); do ln -sf ${pkgs.busybox}/bin/busybox ${path}/bin/$c; done
      printf 'ID=gym\nNAME="gym rootfs"\n' > ${path}/etc/os-release
      echo ct > ${path}/etc/hostname
      ${extra}
    '';
  };
}
