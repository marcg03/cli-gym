# Loads every challenges/<id>/ folder and builds, for each one, the playable runner
# (players), the microVM (vms) and the self-test (tests). See README.md for the
# challenge format.
# src is the flake's own source in the store, which a rebuild drill's VM evaluates.
{ lib, pkgs, nixpkgs, microvm, challengeDir, src ? null, build ? { rev = "unknown"; date = ""; } }:
let
  ids = lib.attrNames (lib.filterAttrs (_: t: t == "directory") (builtins.readDir challengeDir));
  load = id: import (challengeDir + "/${id}");

  # A challenge with a machine, disks or rebuild needs a real system, so it runs in
  # the microVM. One with only files and start runs in the instant sandbox.
  needsVm = id: let c = load id; in c ? machine || c ? disks || c ? rebuild;

  # Blank disks: `disks = [ 512 512 ];` attaches /dev/vda, /dev/vdb... of that many MiB.
  # They are new and empty on every boot, so gym restart starts over from blank disks.
  disks = c: c.disks or [ ];
  letter = i: builtins.elemAt lib.strings.lowerChars i;
  # Storage needs more memory: LUKS alone takes a few hundred MiB to open a volume.
  # Evaluating NixOS in the VM (a rebuild drill) takes over a GiB.
  # A challenge can ask for more with `mem = 1536;` (containers).
  mem = c: c.mem or (if c ? rebuild then 3072 else if disks c == [ ] then 512 else 1024);

  # The usual storage tools, for challenges with disks. LVM comes with NixOS.
  storageTools = with pkgs; [
    parted gptfdisk cryptsetup mdadm e2fsprogs xfsprogs btrfs-progs dosfstools
  ];

  # The editors' settings, plain and comfortable for code: see lib/editors/. vim and
  # neovim read theirs through $VIMINIT, which every runner sets to editorEnv's.
  editorEnv.VIMINIT = "source ${./editors/vimrc}";
  nano = pkgs.symlinkJoin {
    name = "nano";
    paths = [ pkgs.nano ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = "wrapProgram $out/bin/nano --add-flags --rcfile=${pkgs.writeText "nanorc" (
      builtins.readFile ./editors/nanorc + "include \"${pkgs.nano}/share/nano/*.nanorc\"\n")}";
  };

  # Helix, with lib/editors/helix-languages.toml as its config folder.
  helix = pkgs.symlinkJoin {
    name = "helix";
    paths = [ pkgs.helix ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = "wrapProgram $out/bin/hx --set XDG_CONFIG_HOME ${pkgs.runCommand "helix-config" { } ''
      mkdir -p $out/helix
      cp ${./editors/helix-languages.toml} $out/helix/languages.toml
    ''}";
  };

  # Tools you would find on a typical server, so a missing command is never the puzzle.
  # Every editor is there, vim, helix and nano, whichever a challenge opens.
  baseTools = with pkgs; [
    coreutils gnused gnugrep gawk findutils diffutils less vim helix nano
    lsof psmisc procps file tree gnutar gzip gnupatch zsh
  ];

  # The tools a challenge adds to the base ones, such as git: tools = p: [ p.git ];
  tools = c: baseTools ++ (c.tools or (_: [ ])) pkgs;

  # Shell commands that copy a challenge's starting files into the folder dest, then
  # run its init script there (to build what start can't hold, such as a git repo).
  # Files keep their executable bit, but not the store's read-only mode.
  # Starts with mkdir so the script is never empty: systemd refuses a unit without ExecStart.
  copyStart = dest: c: "mkdir -p ${dest}\n" + lib.concatMapStrings (f: ''
    cp --no-preserve=mode ${f} ${dest}/${baseNameOf f}
  '') (c.files or [ ])
  + lib.optionalString (c ? start) ''
    cp -r ${c.start}/. ${dest}/
    chmod -R u+w ${dest}
  ''
  + lib.optionalString (c ? init) ''
    (cd ${dest} && HOME=$PWD bash ${c.init})
  '';

  # Key drills (a challenge with open): `gym open` runs the open command, such as
  # `vim notes.txt`, through keylog.py, which logs the keys you press. Ctrl-Z
  # suspends it as usual. gym check grades the result only, then shows your key
  # count next to the intended solution's, for you to compare.
  opener = c: pkgs.writeShellScript "gym-open" ''
    exec ${pkgs.python3}/bin/python3 ${./keylog.py} "''${GYM_KEYS:-/tmp/.gym-keys}" \
      ${pkgs.bashInteractive}/bin/bash ${lib.escapeShellArg c.open}
  '';

  # How many keys the drill's keys take: a tmux key name such as Enter or C-r is
  # one, any other word is typed letter by letter.
  isKeyName = w:
    builtins.elem w [ "Enter" "Escape" "Space" "Tab" "BSpace" "Up" "Down" "Left" "Right"
                      "Home" "End" "PageUp" "PageDown" "DC" "IC" ]
    || builtins.match "[CM]-.+" w != null
    || builtins.match "F[0-9]+" w != null;
  intendedKeys = c: lib.foldl' (n: w: n + (if isKeyName w then 1 else lib.stringLength w)) 0 c.keys;
  # For the self-test: other words are typed as text (send-keys -l, or f3 would be
  # F3), and tmux reads a word ending in ; as the end of its command unless escaped.
  tmuxWord = w: if lib.hasSuffix ";" w then lib.removeSuffix ";" w + "\\;" else w;

  # The check of a key drill: the drill's own check, then the key count, which
  # never fails the drill.
  keyCheck = c:
    let
      # Give the check a /nix/store shebang, so it also runs in the self-test.
      inner = pkgs.runCommand "check" { } "cp ${c.check} $out; chmod +x $out; patchShebangs $out";
    in pkgs.writeShellScript "check" ''
      ${inner}; rc=$?
      keys=$(${pkgs.python3}/bin/python3 ${./count-keys.py} "''${GYM_KEYS:-/tmp/.gym-keys}")
      echo "keys: $keys (the intended solution takes ${toString (intendedKeys c)})"
      exit "$rc"
    '';
  checkOf = c: if c ? open then keyCheck c else c.check;

  # Bash writes history only on exit. This saves each command to ~/.bash_history as
  # soon as it runs, so the job control and history drills can check what you typed.
  historyNow = ''PROMPT_COMMAND="history -a''${PROMPT_COMMAND:+; $PROMPT_COMMAND}"'';

  # The `gym` command for challenge id. leave says how to get out, restart is the
  # runner's script that starts the challenge over.
  gym = id: leave: restart:
    let c = load id;
    in pkgs.writeShellApplication {
      name = "gym";
      runtimeInputs = [ pkgs.coreutils ];
      checkPhase = "";  # skip shellcheck: the variables above are filled in by Nix
      text = ''
        TITLE=${lib.escapeShellArg c.title} LEAVE=${lib.escapeShellArg leave} RESTART=${restart}
        TASK=${c.task} ANSWER=${c.answer} CHECK=${checkOf c} CHALLENGE=${challengeDir + "/${id}"}
        OPEN=${if c ? open then opener c else ""}
      '' + builtins.readFile ./gym.sh;
    };

  # The NixOS config every challenge's VM starts from, whatever its challenge.
  guestBase = {
    networking.hostName = "gym";
    system.stateVersion = "25.11";
    # The documentation drills turn it back on.
    documentation.enable = lib.mkDefault false;
    nix.enable = false;

    services.getty.autologinUser = "root";
    programs.bash.loginShellInit = "cd /root; gym task";
    # Save each command to ~/.bash_history right away, so checks can see it.
    programs.bash.interactiveShellInit = historyNow;
    environment.variables = editorEnv // {
      # The console is qemu's serial port, so getty says vt220 and helix falls back
      # to its 16-color theme. The host terminal draws the colors: claim a modern one.
      COLORTERM = lib.mkDefault "truecolor";
    };
    systemd.services."serial-getty@".environment.TERM = lib.mkDefault "xterm-256color";
    environment.systemPackages = baseTools;
  };

  # NixOS config shared by the playable microVM and the self-test VM.
  guest = id:
    let c = load id;
    in {
      imports = [ guestBase (c.machine or { }) ];
      environment.variables = c.env or { };

      environment.systemPackages = tools c ++ [ (gym id "poweroff to leave" vmRestart) ]
        ++ lib.optionals (disks c != [ ]) storageTools;

      # mdadm's udev rules create /dev/md* nodes: without them, mdadm --create fails.
      boot.swraid = lib.mkIf (disks c != [ ]) {
        enable = true;
        mdadmConf = "MAILADDR root";
      };

      # Fresh copy of the starting files on every boot (/ is a tmpfs in the microVM).
      systemd.services.gym-setup = {
        wantedBy = [ "multi-user.target" ];
        before = [ "getty.target" ];
        serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
        path = tools c;
        script = copyStart "/root" c;
      };
    };

  # gym restart in the VM: quit qemu with exit code 3 through its isa-debug-exit
  # device (writing 1 to port 0xf4), and the launcher below boots a fresh VM.
  # / is a tmpfs, so there is nothing to save first.
  vmRestart = pkgs.writeShellScript "gym-restart" ''
    printf '\001' | ${pkgs.coreutils}/bin/dd of=/dev/port bs=1 seek=244 count=1 status=none
    echo "could not restart the VM: poweroff, then run the challenge again"
    exit 1
  '';

  # Everything of challenge id's microVM but microvm.nix's module itself.
  vmModules = id:
    let c = load id;
    in [
      (guest id)
      microvmBase
      {
        microvm = {
          mem = mem c;
          # Images in the launcher's folder, which it fills with blank ones before each boot.
          volumes = lib.imap0 (i: size: {
            image = "disk-${letter i}.img";
            inherit size;
            autoCreate = false;
            mountPoint = null;
          }) (disks c);
        };
      }
    ];

  # microvm.nix settings every challenge's VM shares.
  microvmBase.microvm = {
    hypervisor = "qemu";
    vcpu = 1;
    interfaces = [ ];
    socket = null;
    shares = [{ proto = "9p"; tag = "ro-store"; source = "/nix/store"; mountPoint = "/nix/.ro-store"; }];
    qemu.extraArgs = lib.optionals pkgs.stdenv.hostPlatform.isx86
      [ "-device" "isa-debug-exit,iobase=0xf4,iosize=0x04" ];
  };

  # A rebuild drill's VM, where nixos-rebuild works: see rebuild-vm.nix.
  rebuildVm = id: import ./rebuild-vm.nix {
    inherit id src;
    nixpkgs = nixpkgs.outPath;
    microvm = microvm.outPath;
    system = pkgs.stdenv.hostPlatform.system;
  };

  # `nix run .#<id>`: boots the challenge in a qemu microVM on your terminal, and
  # boots it again, fresh, after gym restart.
  vm = id:
    let
      c = load id;
      runner = if c ? rebuild then (rebuildVm id).runner else (nixpkgs.lib.nixosSystem {
        system = pkgs.stdenv.hostPlatform.system;
        modules = [ microvm.nixosModules.microvm ] ++ vmModules id;
      }).config.microvm.declaredRunner;
      blankDisks = lib.concatImapStringsSep "\n" (i: size:
        let img = "disk-${letter (i - 1)}.img";
        in "  rm -f ${img}; truncate -s ${toString size}M ${img}") (disks c);
    in pkgs.writeShellApplication {
      name = id;
      runtimeInputs = [ pkgs.coreutils ];
      # With disks, qemu runs in a temporary folder that holds their images.
      text = lib.optionalString (disks c != [ ]) ''
        dir=$(mktemp -d)
        trap 'rm -rf "$dir"' EXIT
        cd "$dir"
      '' + ''
        while :; do
        ${blankDisks}
          rc=0
          ${runner}/bin/microvm-run || rc=$?
          [ "$rc" = 3 ] || exit "$rc"
          echo "Starting the challenge over."
        done
      '';
    };

  # gym restart in the sandbox: leave the shell with a note, and sandbox.nix
  # empties /root and /tmp, copies the starting files again and opens a new shell.
  sandboxRestart = pkgs.writeShellScript "gym-restart" ''
    touch /tmp/.gym-restart
    kill -USR1 "$GYM_SHELL"
  '';

  # `nix run .#<id>` for a challenge without a machine. See sandbox.nix.
  sandbox = id: import ./sandbox.nix {
    inherit pkgs id historyNow editorEnv;
    display = (load id).display or false;
    tools = tools (load id) ++ [ (gym id "exit to leave" sandboxRestart) ];
    # The Nix drills get a writable /nix/store of their own.
    nixStore = lib.any (t: t.gymNixStore or false) (tools (load id));
    nixBin = lib.foldl (a: t: a // (t.buildBin or { })) { } (tools (load id));
    nixRoots = lib.concatMap (t: t.storeRoots or [ ]) (tools (load id));
    setup = copyStart "/root" (load id);
    shellEnv = (load id).env or { };
    tty = (load id).tty or false;
    netAdmin = lib.any (t: (t.pname or "") == "iproute2") (tools (load id));
    ptrace = (load id).ptrace or false;
  };

  # `nix flake check` for a sandbox challenge: the same assertions as the VM
  # self-test, as a plain build step that takes seconds.
  # A challenge with a display is judged by eye, so its self-test only builds its
  # tools, which builds its official solution.
  # A challenge with cronie also needs a writable /var/spool/cron for crontab, as
  # in the gym: the test then runs in a bubblewrap sandbox inside the build.
  # So does one with iproute2, which changes addresses and routes: as in the gym,
  # it gets a network namespace of its own, where root may change them.
  quickTest = id:
    let
      c = load id;
      cron = lib.any (t: (t.pname or "") == "cronie") (tools c);
      net = lib.any (t: (t.pname or "") == "iproute2") (tools c);
      body = ''
        export CHALLENGE=${challengeDir + "/${id}"} VIMINIT=${lib.escapeShellArg editorEnv.VIMINIT}
        ${lib.concatStrings (lib.mapAttrsToList (k: v: "export ${k}=${lib.escapeShellArg v}\n") (c.env or { }))}
        ${copyStart "root" c}
        cd root
        export HOME=$PWD
        if ../check; then echo "the check passes on the untouched challenge"; exit 1; fi
        bash ${c.solution}
        ../check
      '';
      script = pkgs.writeText "test-${id}.sh" ("set -eu -o pipefail\n" + body);
    in if c.display or false then pkgs.runCommand "test-${id}" { nativeBuildInputs = tools c; } "touch $out"
    # tty = true: the drill works on its terminal (stty, tput), so the test runs on
    # a pseudo-terminal from script. Output through a pty ends its lines in CR LF,
    # which the build log shows as empty lines, so it goes to a log file instead.
    else if c.tty or false then pkgs.runCommand "test-${id}" {
      nativeBuildInputs = tools c ++ [ pkgs.util-linux pkgs.ncurses ];
    } ''
      cp ${c.check} check
      chmod +x check
      patchShebangs check
      export TERM=xterm-256color TERMINFO_DIRS=${pkgs.ncurses}/share/terminfo
      rc=0
      script -qec "bash ${script} > log 2>&1" /dev/null < /dev/null || rc=$?
      cat log
      [ "$rc" = 0 ]
      touch $out
    ''
    else pkgs.runCommand "test-${id}" { nativeBuildInputs = tools c ++ lib.optional (cron || net) pkgs.bubblewrap; } ''
      cp ${c.check} check
      chmod +x check
      patchShebangs check
      ${if cron || net then ''
        bwrap --unshare-user ${lib.optionalString net "--unshare-net --cap-add CAP_NET_ADMIN"} --uid 0 --gid 0 --ro-bind /nix /nix --ro-bind /etc /etc \
          --bind "$PWD" "$PWD" --dev /dev --proc /proc --tmpfs /tmp --dir /var/spool/cron \
          --chdir "$PWD" -- ${pkgs.bash}/bin/bash ${script}
      '' else body}
      touch $out
    '';

  # `nix flake check` for a key drill: the check fails on the untouched drill, and
  # passes after the drill's keys are typed into the program, running in tmux.
  keyTest = id:
    let c = load id;
    in pkgs.runCommand "test-${id}" {
      nativeBuildInputs = tools c ++ [ pkgs.tmux ];
    } ''
      export CHALLENGE=${challengeDir + "/${id}"} HOME=$PWD/home GYM_KEYS=$PWD/keys
      export VIMINIT=${lib.escapeShellArg editorEnv.VIMINIT}
      export TMUX_TMPDIR=$PWD TERMINFO_DIRS=${pkgs.ncurses}/share/terminfo LANG=C.UTF-8
      mkdir home
      ${copyStart "root" c}
      cd root
      if ${keyCheck c}; then echo "the check passes on the untouched challenge"; exit 1; fi
      tmux new-session -d -x 80 -y 24 "env -u TMUX ${opener c}"
      # Wait until the program has drawn its screen, then type one key group at a time.
      for _ in $(seq 100); do tmux capture-pane -p | grep -q . && break; sleep 0.1; done
      sleep 1
      ${lib.concatMapStrings (w: ''
        tmux send-keys ${lib.optionalString (!isKeyName w) "-l "}-- ${lib.escapeShellArg (tmuxWord w)}
        sleep 0.3
      '') c.keys}
      for _ in $(seq 100); do tmux has-session 2>/dev/null || break; sleep 0.1; done
      if tmux has-session 2>/dev/null; then
        echo "still open after the keys:"; tmux capture-pane -p; exit 1
      fi
      ${keyCheck c} > ../result || { cat ../result; exit 1; }
      cat ../result
      grep -qx "keys: ${toString (intendedKeys c)} .*" ../result || { echo "the keys were not counted right"; exit 1; }
      touch $out
    '';

  # `nix flake check` for a VM challenge: the check fails on the untouched challenge
  # and passes after the solution.
  test = id: pkgs.testers.runNixOSTest {
    name = id;
    nodes.machine = {
      imports = [ (guest id) ];
      virtualisation = lib.optionalAttrs (disks (load id) != [ ]) {
        # No root disk, so the blank disks are /dev/vda, /dev/vdb... as in the microVM.
        diskImage = null;
        emptyDiskImages = disks (load id);
        memorySize = mem (load id);
      };
    };
    testScript = ''
      machine.wait_for_unit("multi-user.target")
      print(machine.fail("gym check"))
      machine.succeed("cd /root && bash ${(load id).solution}")
      print(machine.succeed("gym check"))
    '';
  };

  # What most challenges share: the sandbox's base tools, the VM's base system,
  # kernel and qemu, and the tools of the big tracks (C, Nix, git, storage, docs,
  # graphics). Only each challenge's own additions are left for a run to build,
  # and the dev shell keeps all this through garbage collection (see shell).
  # Tools used by only a few drills (containers, uv, cmake...) are left out.
  infra = pkgs.linkFarm "gym-infra" {
    tools = pkgs.linkFarmFromDrvs "gym-shared-tools" (with pkgs; [
      gcc gnumake binutils gdb git jq tmux openssh ripgrep gnupg
      (import ./nix.nix pkgs) pkgsStatic.bash pkgsStatic.busybox (import ./docs.nix pkgs)
      glslang mesa
    ] ++ storageTools ++ lib.attrValues (import ./graphics/shared.nix pkgs));
    sandbox = pkgs.buildEnv {
      name = "gym-sandbox-base";
      paths = baseTools ++ (with pkgs; [ bashInteractive ncurses bubblewrap xauth python3 ]);
    };
    vm = (nixpkgs.lib.nixosSystem {
      system = pkgs.stdenv.hostPlatform.system;
      modules = [ microvm.nixosModules.microvm guestBase microvmBase ];
    }).config.microvm.declaredRunner;
  };
in
{
  inherit vmModules rebuildVm;
  players = lib.genAttrs ids (id: if needsVm id then vm id else sandbox id);
  vms = lib.genAttrs ids vm;
  # selfTest = false skips a challenge the Nix build sandbox can't run, such as gdb
  # on a crashing program (it hangs there, but works in the gym's own sandbox).
  tests = lib.genAttrs (lib.filter (id: (load id).selfTest or true) ids)
    (id: if needsVm id then test id else if (load id) ? open then keyTest id else quickTest id);
  inherit infra;
  # The repo's .envrc loads this shell with nix-direnv, which keeps it, and so
  # GYM_INFRA, from garbage collection.
  shell = pkgs.mkShell {
    packages = [ pkgs.bashInteractive ];
    GYM_INFRA = infra;
  };
  # nix build .#anki-deck: every drill as an Anki note, in result/cli-gym.apkg.
  ankiDeck = pkgs.runCommand "cli-gym-anki" {
    nativeBuildInputs = [ (pkgs.python3.withPackages (p: [ p.genanki p.markdown ])) ];
    BUILD_REV = build.rev;
    BUILD_DATE = build.date;
  } ''
    mkdir $out
    python3 ${../anki}/gen.py ${challengeDir} $out/cli-gym.apkg
  '';
}
