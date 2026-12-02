# `nix run .#<id>` for a challenge without a machine: a bubblewrap sandbox that
# looks like the VM (root in /root, the same tools, the gym command) but starts
# instantly. Only /nix/store is shared with your computer, read-only. /root and
# /tmp are empty tmpfs, there is no network, and everything is gone on exit.
# With display = true, the challenge also gets your desktop (its Wayland or X11
# socket), so a program can open a window on it.
{ pkgs, id, tools, setup, historyNow, display ? false }:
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
  start = pkgs.writeShellScript "gym-${id}-start" ''
    while :; do
      cd /
      find /root /tmp -mindepth 1 ! -path '/tmp/.X*' -delete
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
  '';
in
pkgs.writeShellApplication {
  name = id;
  runtimeInputs = [ pkgs.bubblewrap ] ++ lib.optional display pkgs.xauth;
  text = lib.optionalString display ''
    # Your desktop, if there is one: the Wayland socket, and the X11 socket
    # with a copy of your X cookie that works under the sandbox's host name.
    desktop=()
    wayland=''${WAYLAND_DISPLAY:-}
    [ -n "$wayland" ] && [ "''${wayland#/}" = "$wayland" ] && wayland=''${XDG_RUNTIME_DIR:-}/$wayland
    if [ -n "$wayland" ] && [ -S "$wayland" ]; then
      desktop+=(--bind "$wayland" /run/gym/wayland-0 --setenv WAYLAND_DISPLAY wayland-0)
    fi
    # Only your display's socket goes in, so the sandbox's /tmp/.X11-unix stays its
    # own and render can start its virtual screen there. A lock file held by pid 1
    # (always alive in the sandbox) keeps it off your display's number.
    n=''${DISPLAY:-}; n=''${n#:}; n=''${n%.*}
    if [ -n "$n" ] && [ -S "/tmp/.X11-unix/X$n" ]; then
      xdir=$(mktemp -d)
      trap 'rm -rf "$xdir"' EXIT
      xauth nlist ":$n" 2>/dev/null | sed 's/^..../ffff/' | xauth -f "$xdir/cookie" nmerge - 2>/dev/null || true
      printf '%10d\n' 1 > "$xdir/lock"
      desktop+=(--bind "/tmp/.X11-unix/X$n" "/tmp/.X11-unix/X$n" --ro-bind "$xdir/lock" "/tmp/.X$n-lock"
                --ro-bind "$xdir/cookie" /run/gym/Xauthority
                --setenv DISPLAY ":$n" --setenv XAUTHORITY /run/gym/Xauthority)
    fi
    [ ''${#desktop[@]} = 0 ] || desktop=(--dir /run/gym --setenv XDG_RUNTIME_DIR /run/gym "''${desktop[@]}")
  '' + ''
    ${if display then "" else "desktop=()"}
    bwrap \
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
      "''${desktop[@]}" \
      ${start}
  '';
}
