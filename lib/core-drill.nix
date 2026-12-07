# Machine config for the core dump drills that need the kernel to write a core.
#
#   machine = import ../../lib/core-drill.nix {
#     coredump = false;                     # plain core files instead of systemd-coredump
#     programs = { sleeper = ./sleeper.c; };   # built with -g into /opt/<name>/<name>
#     crashed = true;                       # the three services below crash at boot
#     units = ...; enable = [ ... ]; config = { ... };   # as in systemd-drill.nix
#   };
#
# Login shells start with a soft core size limit of 0 (limits.conf), as on many
# distros. crashed adds ledger.service (SIGSEGV), indexer.service (SIGABRT) and
# photo-resize.service (runs resizer, SIGFPE), oneshots that crash once at
# boot; ledgerLimit is ledger's LimitCORE.
{ coredump ? true, programs ? { }, crashed ? false, ledgerLimit ? "infinity"
, units ? (_: { }), enable ? [ ], config ? { } }:
{ lib, pkgs, ... }:
let
  allPrograms = programs // lib.optionalAttrs crashed {
    ledger = ./core/ledger.c;
    indexer = ./core/indexer.c;
    resizer = ./core/resizer.c;
  };
  build = name: src: pkgs.runCommandCC name { } "mkdir $out; $CC -g -O0 -o $out/${name} ${src}";
  oneshot = desc: exe: limit: ''
    [Unit]
    Description=${desc}

    [Service]
    Type=oneshot
    ExecStart=${exe}
    LimitCORE=${limit}

    [Install]
    WantedBy=multi-user.target
  '';
  crashUnits = lib.optionalAttrs crashed {
    "ledger.service" = oneshot "Post the ledger entries" "/opt/ledger/ledger" ledgerLimit;
    "indexer.service" = oneshot "Index the documents" "/opt/indexer/indexer" "infinity";
    "photo-resize.service" = oneshot "Resize new photos" "/opt/resizer/resizer" "infinity";
  };
in
{
  imports = [
    (import ./systemd-drill.nix {
      units = args: crashUnits // units args;
      enable = lib.attrNames crashUnits ++ enable;
      inherit config;
    })
  ];
  systemd.coredump.enable = coredump;
  security.pam.loginLimits = [ { domain = "*"; type = "soft"; item = "core"; value = "0"; } ];
  system.activationScripts.coreDrillPrograms = lib.concatStrings (lib.mapAttrsToList (name: src: ''
    install -D -m 755 ${build name src}/${name} /opt/${name}/${name}
  '') allPrograms);
}
