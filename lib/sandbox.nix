# `nix run .#<id>` for a challenge without a machine: a bubblewrap sandbox that
# looks like the VM (root in /root, the same tools, the gym command) but starts
# instantly. Only /nix/store is shared with your computer, read-only. /root and
# /tmp are empty tmpfs, there is no network, and everything is gone on exit.
{ pkgs, id, tools, setup }:
let
  env = pkgs.buildEnv {
    name = "gym-${id}-tools";
    paths = tools ++ [ pkgs.bashInteractive pkgs.ncurses ];
  };

  etc = pkgs.runCommand "gym-${id}-etc" { } ''
    mkdir $out
    echo 'root:x:0:0:root:/root:${pkgs.bashInteractive}/bin/bash' > $out/passwd
    echo 'root:x:0:' > $out/group
    echo 'PS1="root@gym:\w# "' > $out/bashrc
  '';

  start = pkgs.writeShellScript "gym-${id}-start" ''
    ${setup}
    cd /root
    gym task
    exec bash --rcfile /etc/bashrc -i
  '';
in
pkgs.writeShellApplication {
  name = id;
  runtimeInputs = [ pkgs.bubblewrap ];
  text = ''
    exec bwrap \
      --unshare-all --unshare-user --die-with-parent \
      --uid 0 --gid 0 --hostname gym \
      --ro-bind /nix/store /nix/store \
      --proc /proc --dev /dev --tmpfs /tmp --tmpfs /root \
      --ro-bind ${etc} /etc \
      --symlink ${pkgs.bashInteractive}/bin/bash /bin/sh \
      --symlink ${pkgs.coreutils}/bin/env /usr/bin/env \
      --chdir /root \
      --clearenv \
      --setenv PATH ${env}/bin \
      --setenv HOME /root --setenv USER root \
      --setenv TERM "''${TERM:-xterm}" \
      --setenv TERMINFO_DIRS ${pkgs.ncurses}/share/terminfo \
      --setenv LANG C.UTF-8 \
      ${start}
  '';
}
