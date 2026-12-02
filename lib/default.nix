# Loads every challenges/<id>/ folder and builds, for each one, the playable runner
# (players), the microVM (vms) and the self-test (tests). See README.md for the
# challenge format.
{ lib, pkgs, nixpkgs, microvm, challengeDir, build ? { rev = "unknown"; date = ""; } }:
let
  ids = lib.attrNames (lib.filterAttrs (_: t: t == "directory") (builtins.readDir challengeDir));
  load = id: import (challengeDir + "/${id}");

  # A challenge with a machine needs a real system, so it runs in the microVM.
  # One with only files and start runs in the instant sandbox.
  needsVm = id: (load id) ? machine;

  # Tools you would find on a typical server, so a missing command is never the puzzle.
  baseTools = with pkgs; [
    coreutils gnused gnugrep gawk findutils diffutils less vim nano
    lsof psmisc procps file tree gnutar gzip gnupatch zsh
  ];

  # The tools a challenge adds to the base ones, such as git: tools = p: [ p.git ];
  tools = c: baseTools ++ (c.tools or (_: [ ])) pkgs;

  # Shell commands that copy a challenge's starting files into the folder dest, then
  # run its init script there (to build what start can't hold, such as a git repo).
  # Starts with mkdir so the script is never empty: systemd refuses a unit without ExecStart.
  copyStart = dest: c: "mkdir -p ${dest}\n" + lib.concatMapStrings (f: ''
    cp --no-preserve=mode ${f} ${dest}/${baseNameOf f}
  '') (c.files or [ ])
  + lib.optionalString (c ? start) ''
    cp -r --no-preserve=mode ${c.start}/. ${dest}/
  ''
  + lib.optionalString (c ? init) ''
    (cd ${dest} && HOME=$PWD bash ${c.init})
  '';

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
        TASK=${c.task} ANSWER=${c.answer} CHECK=${c.check} CHALLENGE=${challengeDir + "/${id}"}
      '' + builtins.readFile ./gym.sh;
    };

  # NixOS config shared by the playable microVM and the self-test VM.
  guest = id:
    let c = load id;
    in {
      imports = [ (c.machine or { }) ];
      networking.hostName = "gym";
      system.stateVersion = "25.11";
      documentation.enable = false;
      nix.enable = false;

      services.getty.autologinUser = "root";
      programs.bash.loginShellInit = "cd /root; gym task";
      # Save each command to ~/.bash_history right away, so checks can see it.
      programs.bash.interactiveShellInit = historyNow;

      environment.systemPackages = tools c ++ [ (gym id "poweroff to leave" vmRestart) ];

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

  # `nix run .#<id>`: boots the challenge in a qemu microVM on your terminal, and
  # boots it again, fresh, after gym restart.
  vm = id:
    let
      runner = (nixpkgs.lib.nixosSystem {
        system = pkgs.stdenv.hostPlatform.system;
        modules = [
          microvm.nixosModules.microvm
          (guest id)
          {
            microvm = {
              hypervisor = "qemu";
              mem = 512;
              vcpu = 1;
              interfaces = [ ];
              socket = null;
              shares = [{ proto = "9p"; tag = "ro-store"; source = "/nix/store"; mountPoint = "/nix/.ro-store"; }];
              qemu.extraArgs = lib.optionals pkgs.stdenv.hostPlatform.isx86
                [ "-device" "isa-debug-exit,iobase=0xf4,iosize=0x04" ];
            };
          }
        ];
      }).config.microvm.declaredRunner;
    in pkgs.writeShellApplication {
      name = id;
      text = ''
        while :; do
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
    inherit pkgs id historyNow;
    display = (load id).display or false;
    tools = tools (load id) ++ [ (gym id "exit to leave" sandboxRestart) ];
    # The Nix drills get a writable /nix/store of their own.
    nixStore = lib.any (t: t.gymNixStore or false) (tools (load id));
    setup = copyStart "/root" (load id);
  };

  # `nix flake check` for a sandbox challenge: the same assertions as the VM
  # self-test, as a plain build step that takes seconds.
  # A challenge with a display is judged by eye, so its self-test only builds its
  # tools, which builds its official solution.
  # A challenge with cronie also needs a writable /var/spool/cron for crontab, as
  # in the gym: the test then runs in a bubblewrap sandbox inside the build.
  quickTest = id:
    let
      c = load id;
      cron = lib.any (t: (t.pname or "") == "cronie") (tools c);
      body = ''
        export CHALLENGE=${challengeDir + "/${id}"}
        ${copyStart "root" c}
        cd root
        export HOME=$PWD
        if ../check; then echo "the check passes on the untouched challenge"; exit 1; fi
        bash ${c.solution}
        ../check
      '';
      script = pkgs.writeText "test-${id}.sh" ("set -eu -o pipefail\n" + body);
    in if c.display or false then pkgs.runCommand "test-${id}" { nativeBuildInputs = tools c; } "touch $out"
    else pkgs.runCommand "test-${id}" { nativeBuildInputs = tools c ++ lib.optional cron pkgs.bubblewrap; } ''
      cp ${c.check} check
      chmod +x check
      patchShebangs check
      ${if cron then ''
        bwrap --unshare-user --uid 0 --gid 0 --ro-bind /nix /nix --ro-bind /etc /etc \
          --bind "$PWD" "$PWD" --dev /dev --proc /proc --tmpfs /tmp --dir /var/spool/cron \
          --chdir "$PWD" -- ${pkgs.bash}/bin/bash ${script}
      '' else body}
      touch $out
    '';

  # `nix flake check` for a VM challenge: the check fails on the untouched challenge
  # and passes after the solution.
  test = id: pkgs.testers.runNixOSTest {
    name = id;
    nodes.machine.imports = [ (guest id) ];
    testScript = ''
      machine.wait_for_unit("gym-setup.service")
      print(machine.fail("gym check"))
      machine.succeed("cd /root && bash ${(load id).solution}")
      print(machine.succeed("gym check"))
    '';
  };
in
{
  players = lib.genAttrs ids (id: if needsVm id then vm id else sandbox id);
  vms = lib.genAttrs ids vm;
  # selfTest = false skips a challenge the Nix build sandbox can't run, such as gdb
  # on a crashing program (it hangs there, but works in the gym's own sandbox).
  tests = lib.genAttrs (lib.filter (id: (load id).selfTest or true) ids)
    (id: if needsVm id then test id else quickTest id);
  shell = pkgs.mkShell { packages = [ pkgs.bashInteractive ]; };
  # nix build .#anki-deck: every drill as an Anki note, in result/cli-gym.apkg.
  ankiDeck = pkgs.runCommand "cli-gym-anki" {
    nativeBuildInputs = [ (pkgs.python3.withPackages (p: [ p.genanki p.markdown ])) ];
    BUILD_REV = build.rev;
    BUILD_DATE = build.date;
  } ''
    mkdir $out
    python3 ${../anki/gen.py} ${challengeDir} $out/cli-gym.apkg
  '';
}
