# `nix run .#<id>` for a challenge without a machine: a bubblewrap sandbox that
# looks like the VM (root in /root, the same tools, the gym command) but starts
# instantly. Only /nix/store is shared with your computer, read-only. /root, /tmp
# and the crontab spool /var/spool/cron start empty, there is no network, and
# everything is gone on exit.
#
# With display = true, the challenge also gets your desktop (its Wayland or X11
# socket), so a program can open a window on it.
#
# With nixStore (the Nix drills), /nix/store is instead a store of its own that
# Nix can write to: an empty tmpfs that shows only the gym's own store paths
# (read-only, registered and kept alive by a GC root), so what you build there
# is a real path under /nix/store, and GC never touches your computer's store.
#
# With netAdmin (drills with iproute2), root in the sandbox may change addresses
# and routes (CAP_NET_ADMIN), only in the sandbox's own network namespace.
#
# With ptrace (drills that attach to a running process: gdb -p, gcore, strace -p,
# /proc/PID/mem), root in the sandbox gets CAP_SYS_PTRACE. The target is started
# by the drill's init, so it is not a descendant of your shell, and a host with
# kernel.yama.ptrace_scope = 1 (the NixOS default) refuses the attach without it.
# The capability is held in the sandbox's own user namespace, so it reaches only
# the sandbox's processes, as root in a real machine would.
{ pkgs, id, tools, setup, historyNow, nixStore ? false, nixBin ? { }, nixRoots ? [ ], display ? false, editorEnv, shellEnv ? { }, tty ? false, netAdmin ? false, ptrace ? false }:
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
    saved=$(stty -g 2>/dev/null) || saved=
    while :; do
      # Ignoring SIGTTOU lets stty work after the shell left this process in the
      # background; in a subshell, so the shell below still gets it.
      [ -z "$saved" ] || (trap "" TTOU; stty "$saved" 2>/dev/null) || true
      cd /
      find /root /tmp /var/spool/cron -mindepth 1 ! -path '/tmp/.X*' -delete
      ${lib.optionalString nixStore "${resetStore}"}
      ${if tty then ''
        # After gym restart this script may be in the background, and the drill's
        # init.sh changes the terminal (stty): let it.
        (
          trap "" TTOU
          ${setup}
        )
      '' else setup}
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

  # Empties the Nix drills' store (all but the gym's own paths, bound read-only
  # by the runner below) and its database, then registers the gym's paths and
  # roots them so GC keeps them.
  resetStore = pkgs.writeShellScript "gym-reset-store" ''
    for p in /nix/store/* /nix/store/.links; do
      [ -e "$p" ] || [ -L "$p" ] || continue
      grep -qxF "$p" "$GYM_NIX_CLOSURE/store-paths" && continue
      chmod -R u+w "$p"; rm -rf "$p"
    done
    rm -rf /nix/var/nix
    nix-store --load-db < "$GYM_NIX_CLOSURE/registration"
    mkdir -p /nix/var/nix/gcroots
    for r in $GYM_NIX_ROOTS; do ln -s "$r" "/nix/var/nix/gcroots/gym-''${r#/nix/store/}"; done
  '';

  # The store paths the sandbox needs, for nixStore.
  # The vimrc is named only in $VIMINIT, so a file that mentions it brings it along.
  roots = [ start env etc pkgs.bashInteractive pkgs.coreutils pkgs.ncurses
    (pkgs.writeText "gym-editor-env" editorEnv.VIMINIT) ];
  closure = pkgs.closureInfo { rootPaths = roots; };
in
pkgs.writeShellApplication {
  name = id;
  runtimeInputs = [ pkgs.bubblewrap ] ++ lib.optional display pkgs.xauth;
  text = ''
    # The terminal drills change your terminal's settings (stty): put them back
    # when you leave. The shell in the sandbox may leave this script in the
    # background, where changing the terminal needs SIGTTOU ignored.
    stty=${pkgs.coreutils}/bin/stty
    saved=$($stty -g 2>/dev/null) || saved=
    restore() { [ -z "$saved" ] || (trap "" TTOU; $stty "$saved" 2>/dev/null) || true; }
    trap restore EXIT
  '' + (if display then ''
    # Your desktop, if there is one: the Wayland socket, and the X11 socket
    # with a copy of your X cookie that works under the sandbox's host name.
    desktop=()
    wayland=''${WAYLAND_DISPLAY:-}
    [ -n "$wayland" ] && [ "''${wayland#/}" = "$wayland" ] && wayland=''${XDG_RUNTIME_DIR:-}/$wayland
    if [ -n "$wayland" ] && [ -S "$wayland" ]; then
      desktop+=(--bind "$wayland" /run/gym/wayland-0 --setenv WAYLAND_DISPLAY wayland-0)
    fi
    # Only your display's socket goes in, so the sandbox's /tmp/.X11-unix stays
    # its own (the host's folder would belong to nobody in here).
    n=''${DISPLAY:-}; n=''${n#:}; n=''${n%.*}
    if [ -n "$n" ] && [ -S "/tmp/.X11-unix/X$n" ]; then
      xdir=$(mktemp -d)
      trap 'rm -rf "$xdir"; restore' EXIT
      xauth nlist ":$n" 2>/dev/null | sed 's/^..../ffff/' | xauth -f "$xdir/cookie" nmerge - 2>/dev/null || true
      desktop+=(--bind "/tmp/.X11-unix/X$n" "/tmp/.X11-unix/X$n"
                --ro-bind "$xdir/cookie" /run/gym/Xauthority
                --setenv DISPLAY ":$n" --setenv XAUTHORITY /run/gym/Xauthority)
    fi
    [ ''${#desktop[@]} = 0 ] || desktop=(--dir /run/gym --setenv XDG_RUNTIME_DIR /run/gym "''${desktop[@]}")
    # Your GPU, if there is one: Mesa opens /dev/dri and reads /sys to tell
    # which card it is. Without them it draws on the CPU (llvmpipe).
    desktop+=(--dev-bind-try /dev/dri /dev/dri --ro-bind-try /sys /sys)
  '' else ''
    desktop=()
  '') + (if nixStore then ''
    store=(--tmpfs /nix/store --tmpfs /nix/var)
    while read -r p; do store+=(--ro-bind "$p" "$p"); done < ${closure}/store-paths
    # Outside /nix/store, so GC doesn't see it as a path to delete.
    store+=(--ro-bind ${closure} /nix/var/gym-closure)
    # After --clearenv, which drops what comes before it.
    vars=(--setenv GYM_NIX_CLOSURE /nix/var/gym-closure
      --setenv GYM_NIX_ROOTS ${lib.escapeShellArg (toString roots)}
      --setenv GYM_NIX_STORE local --setenv GYM_NIX_ROOT /)
  '' else ''
    store=(--ro-bind /nix/store /nix/store)
    vars=()
  '') + ''
    # GYM_EDITOR=hx nix run ... makes helix the editor that crontab -e, git commit,
    # visudo and the like open. Without it they open what they always do.
    [ -z "''${GYM_EDITOR:-}" ] || vars+=(--setenv EDITOR "$GYM_EDITOR" --setenv VISUAL "$GYM_EDITOR")
    # GYM_SOFTWARE_GL=1 nix run ... draws the graphics drills on the CPU.
    [ -z "''${GYM_SOFTWARE_GL:-}" ] || vars+=(--setenv GYM_SOFTWARE_GL "$GYM_SOFTWARE_GL")
    # Keep the terminal's truecolor support visible, or helix falls back to its
    # 16-color theme, which paints every space and line end grey.
    [ -z "''${COLORTERM:-}" ] || vars+=(--setenv COLORTERM "$COLORTERM")
    # Not exec: the trap above removes the X cookie copy afterwards.
    bwrap \
      --unshare-all --unshare-user --die-with-parent \
      --uid 0 --gid 0 --hostname gym ${lib.optionalString netAdmin "--cap-add CAP_NET_ADMIN"} ${lib.optionalString ptrace "--cap-add CAP_SYS_PTRACE"} \
      "''${store[@]}" \
      --proc /proc --dev /dev --tmpfs /tmp --tmpfs /root \
      --dir /var/spool/cron \
      --ro-bind ${etc} /etc \
      --symlink ${pkgs.bashInteractive}/bin/bash /bin/sh \
      ${lib.concatStrings (lib.mapAttrsToList (k: v: "--symlink ${v} ${k} ") nixBin)}\
      --symlink ${pkgs.coreutils}/bin/env /usr/bin/env \
      --symlink ${pkgs.vim}/bin/vim /usr/bin/vi \
      --chdir /root \
      --clearenv \
      --setenv PATH ${env}/bin \
      --setenv HOME /root --setenv USER root \
      --setenv TERM "''${TERM:-xterm}" \
      --setenv TERMINFO_DIRS ${pkgs.ncurses}/share/terminfo \
      --setenv LANG C.UTF-8 \
      --setenv VIMINIT ${lib.escapeShellArg editorEnv.VIMINIT} \
      "''${vars[@]}" \
      ${lib.concatStrings (lib.mapAttrsToList (k: v: "--setenv ${k} ${lib.escapeShellArg v} ") shellEnv)}\
      "''${desktop[@]}" \
      ${start}
  '';
}
