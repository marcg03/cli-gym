# Loads every challenges/<id>/ folder and builds, for each one, the playable runner
# (players), the microVM (vms) and the self-test (tests). See README.md for the
# challenge format.
{ lib, pkgs, nixpkgs, microvm, challengeDir }:
let
  ids = lib.attrNames (lib.filterAttrs (_: t: t == "directory") (builtins.readDir challengeDir));
  load = id: import (challengeDir + "/${id}");

  # A challenge with a machine needs a real system, so it runs in the microVM.
  # One with only files and start runs in the instant sandbox.
  needsVm = id: (load id) ? machine;

  # Tools you would find on a typical server, so a missing command is never the puzzle.
  baseTools = with pkgs; [
    coreutils gnused gnugrep gawk findutils diffutils less vim nano
    lsof psmisc file tree
  ];

  # Shell commands that copy a challenge's starting files into the folder dest.
  # Starts with mkdir so the script is never empty: systemd refuses a unit without ExecStart.
  copyStart = dest: c: "mkdir -p ${dest}\n" + lib.concatMapStrings (f: ''
    cp --no-preserve=mode ${f} ${dest}/${baseNameOf f}
  '') (c.files or [ ])
  + lib.optionalString (c ? start) ''
    cp -r --no-preserve=mode ${c.start}/. ${dest}/
  '';

  # The `gym` command for challenge id. leave says how to get out.
  gym = id: leave:
    let c = load id;
    in pkgs.writeShellApplication {
      name = "gym";
      runtimeInputs = [ pkgs.coreutils ];
      checkPhase = "";  # skip shellcheck: the variables above are filled in by Nix
      text = ''
        TITLE=${lib.escapeShellArg c.title} LEAVE=${lib.escapeShellArg leave}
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

      environment.systemPackages = baseTools ++ [ (gym id "poweroff to leave") ];

      # Fresh copy of the starting files on every boot (/ is a tmpfs in the microVM).
      systemd.services.gym-setup = {
        wantedBy = [ "multi-user.target" ];
        before = [ "getty.target" ];
        serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
        script = copyStart "/root" c;
      };
    };

  # `nix run .#<id>`: boots the challenge in a qemu microVM on your terminal.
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
            };
          }
        ];
      }).config.microvm.declaredRunner;
    in runner // { meta = (runner.meta or { }) // { mainProgram = "microvm-run"; }; };

  # `nix run .#<id>` for a challenge without a machine. See sandbox.nix.
  sandbox = id: import ./sandbox.nix {
    inherit pkgs id;
    tools = baseTools ++ [ (gym id "exit to leave") ];
    setup = copyStart "/root" (load id);
  };

  # `nix flake check` for a sandbox challenge: the same assertions as the VM
  # self-test, as a plain build step that takes seconds.
  quickTest = id:
    let c = load id;
    in pkgs.runCommand "test-${id}" { nativeBuildInputs = baseTools; } ''
      cp ${c.check} check
      chmod +x check
      patchShebangs check
      export CHALLENGE=${challengeDir + "/${id}"}
      ${copyStart "root" c}
      cd root
      if ../check; then echo "the check passes on the untouched challenge"; exit 1; fi
      bash ${c.solution}
      ../check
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
  tests = lib.genAttrs ids (id: if needsVm id then test id else quickTest id);
  shell = pkgs.mkShell { packages = [ pkgs.bashInteractive ]; };
}
