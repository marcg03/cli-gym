# `nix run .#<id>` for a challenge without a machine: a bubblewrap sandbox that
# looks like the VM (root in /root, the same tools, the gym command) but starts
# instantly. Only /nix/store is shared with your computer, read-only. /root and
# /tmp are empty tmpfs, there is no network, and everything is gone on exit.
{ pkgs, id, tools, setup, historyNow, caps ? false }:
let
  inherit (pkgs) lib;
  env = pkgs.buildEnv {
    name = "gym-${id}-tools";
    paths = tools ++ [ pkgs.bashInteractive pkgs.ncurses ];
  };

  etc = pkgs.runCommand "gym-${id}-etc" { } ''
    mkdir $out
    echo 'root:x:0:0:root:/root:${pkgs.bashInteractive}/bin/bash' > $out/passwd
    echo 'root:x:0:' > $out/group
    echo 'PS1="root@gym:\w# "; export GYM_SHELL=$$; trap "exit 0" USR1' > $out/bashrc
    echo ${lib.escapeShellArg historyNow} >> $out/bashrc
  '';

  # Runs the challenge, and runs it again from scratch after gym restart.
  start = pkgs.writeShellScript "gym-${id}-start" (lib.optionalString caps ''
    # Nix's build sandbox mounts a fresh /proc, which the kernel refuses while
    # parts of ours are covered (bubblewrap covers some when run as root).
    ${pkgs.gnugrep}/bin/grep -o ' /proc/[^ ]*' /proc/self/mountinfo | sort -r |
      while read -r m; do ${pkgs.util-linux}/bin/umount "$m" 2>/dev/null || true; done
  '' + ''
    while :; do
      cd /
      find /root /tmp -mindepth 1 -delete
      ${setup}
      cd /root
      gym task
      # Leaving is always a clean exit: bash would pass on the status of your last
      # command, and a failed one would stop a loop of nix run commands.
      bash --rcfile /etc/bashrc -i || true
      [ -e /tmp/.gym-restart ] || exit 0
      echo
      echo "Starting the challenge over."
      echo
    done
  '');
in
pkgs.writeShellApplication {
  name = id;
  runtimeInputs = [ pkgs.bubblewrap ];
  text = ''
    exec bwrap \
      --unshare-all --unshare-user --die-with-parent \
      --uid 0 --gid 0 --hostname gym ${lib.optionalString caps "--cap-add ALL"} \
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
